From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Sun, 25 Feb 2024 13:13:22 +0000
Message-ID: <263108.rc1501819043@nixpkgs.nixlore.dev>
In-Reply-To: <263108.rc1499890896@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev> <263108.rc1499890896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#discussion_r1501819043
X-GitHub-Login: minijackson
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

`${lib.getExe pkg}` already does `${lib.getBin pkg}/bin/pkg` so this can be simplified further with:

```
--prefix QUARTO_DENO : ${lib.getExe deno} \
...
```
