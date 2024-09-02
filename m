From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Mon, 02 Sep 2024 04:17:13 +0000
Message-ID: <338010.rc1740305315@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1740305315
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -38,40 +53,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    runHook postInstall
> +  postInstall = ''
> +    install -D -t $out/bin bin/cask
>    '';
>  
> -  meta = with lib; {
> +  passthru.updateScript = gitUpdater {

Upstream changes `bin/cask` slightly in the latest version so our patch needs to be changed as well.

r-ryantm won't create an update PR for this package because it fails to build the latest version.  So we have to bump it manually.
