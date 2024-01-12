From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: document LuaLaTeX font cache
Date: Fri, 12 Jan 2024 15:06:54 +0000
Message-ID: <280080.rc1450579206@nixpkgs.nixlore.dev>
In-Reply-To: <280080.patch.d22588d955c1@nixpkgs.nixlore.dev>
References: <280080@nixpkgs.nixlore.dev> <280080.patch.d22588d955c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280080#discussion_r1450579206
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -208,3 +208,26 @@ EOF
> [...]
> +  buildInputs = [ pkgs.texliveFull ];
> +  buildPhase = ''
> +    mkdir $out
> +    echo '\documentclass{article} \begin{document} Hello world \end{document}' > main.tex
> +    env HOME=$(mktemp -d) lualatex  -interaction=nonstopmode -output-format=pdf -output-directory=$out ./main.tex
> +  '';
> +  phases = [ "buildPhase" ];
> +};

```suggestion
buildCommandNoCC "lualatex-hello-world" {
  buildInputs = [ texliveFull ];
} ''
  mkdir $out
  echo '\documentclass{article} \begin{document} Hello world \end{document}' > main.tex
  env HOME=$(mktemp -d) lualatex  -interaction=nonstopmode -output-format=pdf -output-directory=$out ./main.tex
'';
```
