From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Wed, 17 Jul 2024 16:30:37 +0000
Message-ID: <326981.rc1681355490@nixpkgs.nixlore.dev>
In-Reply-To: <326981@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#discussion_r1681355490
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lspce/package.nix b/pkgs/by-name/ls/lspce/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +        mv $f $out/share/emacs/site-lisp/lspce-module.''${f##*.}
> +      done
> +      rmdir $out/lib
> +    '';
> +
> +    passthru = {
> +      elisp-package = callPackage ./elisp-package.nix {
> +        inherit (emacsPackages) f markdown-mode melpaBuild yasnippet;

This way of introducing elisp dependencies is wrong because dependencies listed here is always from `emacsPackage` which equals to `pkgs.emacs.pkgs`.

For example, if `pkgs.emacs-nox` is used, these dependencies should be from `pkgs.emacs-nox.pkgs`.
