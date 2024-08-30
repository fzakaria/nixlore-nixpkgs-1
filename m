From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Fri, 30 Aug 2024 02:57:39 +0000
Message-ID: <338010.rc1737706195@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1737706195
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -38,30 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -  buildPhase = ''
> -    runHook preBuild
> +  ];
>  
> -    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> +  propagatedUserEnvPkgs = [
> +    coreutils # cask needs readlink

It looks like you choose the first method I mentioned [here](https://github.com/NixOS/nixpkgs/pull/338010/files#r1735648450).  ~Note than readlink is not used on darwin, `python` is used instead.  Similarly, `python` is not used on non-darwin systems.~

Would you consider switching to the second method which makes things a lot easier?
