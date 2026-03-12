#!/bin/bash
mkdir -p organizacao/textos
mkdir -p organizacao/imagens
mkdir -p organizacao/codigos
mkdir -p organizacao/outros

count=0

for file in *; do
	[ -f "$file" ] || continue
	[ "$file" = "organizacao.sh" ] && continue

	case "$file" in
		*.txt|*.pdf)
			mv "$file" organizacao/textos/
			;;
		*.png|*.jpg|*.jpeg)
			mv "$file" organizacao/imagens/
			;;
		*.c|*.sh)
			mv "$file" organizacao/codigos/
			;;
		*)
			mv "$file" organizacao/outros/
			;;
	esac
((count ++))

done

echo "Organização concluída com sucesso!"
echo "Total de arquivos movidos: $count"
