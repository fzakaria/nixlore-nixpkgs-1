From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add two parameters to genericBuild to control errors
Date: Sat, 20 Jul 2024 14:10:47 +0000
Message-ID: <328573.rc1685445732@nixpkgs.nixlore.dev>
In-Reply-To: <328573.rc1685445044@nixpkgs.nixlore.dev>
References: <328573@nixpkgs.nixlore.dev> <328573.rc1685445044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328573#discussion_r1685445732
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -82,8 +86,8 @@ stdenv.mkDerivation (finalAttrs: ({
>      addEmacsVars "$out"
>  
>      find $out/share/emacs -type f -name '*.el' -print0 \
> -      | xargs -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
> -          "emacs --batch --eval '(setq large-file-warning-threshold nil)' -f batch-native-compile {} || true"
> +      | xargs --verbose -0 -I {} -n 1 -P $NIX_BUILD_CORES sh -c \
> +          "emacs --batch --eval '(setq large-file-warning-threshold nil)' --eval '(setq byte-compile-error-on-warn ${if finalAttrs.turnCompilationWarningToError then "t" else "nil"})' -f batch-native-compile {} || exit ${if finalAttrs.ignoreCompilationError then "0" else "\\$?"}"

It's fine.  It is a subshell launched by `xargs` (note the `sh -c`).
