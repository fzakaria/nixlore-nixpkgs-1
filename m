From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lspce: 1.0.0-unstable-2024-02-03 -> 1.1.0-unstable-2024-07-13
Date: Thu, 18 Jul 2024 01:34:47 +0000
Message-ID: <326981.rc1681965273@nixpkgs.nixlore.dev>
In-Reply-To: <326981.rc1681355490@nixpkgs.nixlore.dev>
References: <326981@nixpkgs.nixlore.dev> <326981.rc1681355490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326981#discussion_r1681965273
X-GitHub-Login: AndersonTorres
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

Oh, how could I forget the elisp packages not being retrieved from Hydra I reported since ~~Heian era~~ https://github.com/NixOS/nixpkgs/issues/324912 ?...
