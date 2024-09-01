From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set foundMakefile in buildPhase of elisp builders
Date: Sun, 01 Sep 2024 12:31:33 +0000
Message-ID: <338604.rc1740095401@nixpkgs.nixlore.dev>
In-Reply-To: <338604.rc1740090411@nixpkgs.nixlore.dev>
References: <338604@nixpkgs.nixlore.dev> <338604.rc1740090411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338604#discussion_r1740095401
X-GitHub-Login: jian-lin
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

Actually, I think this message is not very helpful in our buildPhase.  What about deleting it?
