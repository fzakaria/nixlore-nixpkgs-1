From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set foundMakefile in buildPhase of elisp builders
Date: Sun, 01 Sep 2024 12:04:20 +0000
Message-ID: <338604.rc1740090411@nixpkgs.nixlore.dev>
In-Reply-To: <338604.patch.ad0aa8e34d25@nixpkgs.nixlore.dev>
References: <338604@nixpkgs.nixlore.dev> <338604.patch.ad0aa8e34d25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338604#discussion_r1740090411
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -126,6 +126,13 @@ EOF
>    buildPhase = args.buildPhase or ''
>      runHook preBuild
>  
> +    # This is copied from stdenv buildPhase. foundMakefile is used in stdenv checkPhase.
> +    if [[ -z "''${makeFlags-}" && -z "''${makefile:-}" && ! ( -e Makefile || -e makefile || -e GNUmakefile ) ]]; then
> +      echo "no Makefile"

```suggestion
      nixInfoLog "no Makefile found"
```
