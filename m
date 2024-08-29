From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Thu, 29 Aug 2024 05:41:46 +0000
Message-ID: <338010.rc1735597948@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1735597948
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,67 +1,58 @@
> [...]
> -    runHook preInstall
> -
> +  postInstall = ''
>      mkdir -p $out/bin
> -    install -Dm444 -t $out/share/emacs/site-lisp/cask *.el *.elc
> -    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin bin/cask
> +    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin $sourceRoot/bin/cask
>      ln -s $out/share/emacs/site-lisp/cask/bin/cask $out/bin/cask

`LISPDIR` is changed from `$out/share/emacs/site-lisp/cask` to `$out/share/emacs/site-lisp/elpa/cask-version`.  So these lines need update.
