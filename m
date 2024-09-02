From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 01:37:30 +0000
Message-ID: <338010.rc1740245421@nixpkgs.nixlore.dev>
In-Reply-To: <338010.rc1739646264@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.rc1739646264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1740245421
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -38,30 +56,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postInstall = ''
>      mkdir -p $out/bin
> -    install -Dm444 -t $out/share/emacs/site-lisp/cask *.el *.elc
> -    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin bin/cask
> -    ln -s $out/share/emacs/site-lisp/cask/bin/cask $out/bin/cask
> -
> -    runHook postInstall
> +    install -Dm755 -t $out/bin $sourceRoot/bin/cask

Maybe in a short future it can be changed to [installBin](https://github.com/NixOS/nixpkgs/pull/332612):
- https://nixpkgs-tracker.ocfox.me/?pr=332612
