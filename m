From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Sat, 24 Feb 2024 11:38:49 +0000
Message-ID: <263108.rc1501413145@nixpkgs.nixlore.dev>
In-Reply-To: <263108.rc1499890896@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev> <263108.rc1499890896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#discussion_r1501413145
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -18,35 +19,33 @@
> [...]
>    preFixup = ''
>      wrapProgram $out/bin/quarto \
> -      --prefix PATH : ${lib.makeBinPath [ deno ]} \
> +      --prefix QUARTO_DENO : ${deno}/bin/deno \
>        --prefix QUARTO_PANDOC : ${pandoc}/bin/pandoc \
>        --prefix QUARTO_ESBUILD : ${esbuild}/bin/esbuild \
>        --prefix QUARTO_DART_SASS : ${dart-sass}/bin/dart-sass \
> +      --prefix QUARTO_TYPST : ${typst}/bin/typst \

Sorry, not experienced with lib.getExe, is this what you had in mind?

```
      --prefix QUARTO_DENO : ${lib.getBin deno}/bin/deno \
      --prefix QUARTO_PANDOC : ${lib.getBin pandoc}/bin/pandoc \
      --prefix QUARTO_ESBUILD : ${lib.getBin esbuild}/bin/esbuild \
      --prefix QUARTO_DART_SASS : ${lib.getBin dart-sass}/bin/dart-sass \
      --prefix QUARTO_TYPST : ${lib.getBin typst}/bin/typst \
```
