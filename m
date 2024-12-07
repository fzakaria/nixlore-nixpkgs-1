From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Sat, 07 Dec 2024 23:05:31 +0000
Message-ID: <357053.rc1874577571@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.255012c708de@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.255012c708de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1874577571
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/test.nix b/nixos/modules/system/etc/test.nix
> @@ -64,7 +64,14 @@ lib.recurseIntoAttrs {
> [...]
> +      if [ -e "$NIX_ATTRS_SH_FILE" ]; then
> +        export FAKECHROOT_EXCLUDE_PATH=$FAKECHROOT_EXCLUDE_PATH:$NIX_ATTRS_SH_FILE
> +      fi
> +      fakechroot fakeroot chroot $PWD/fake-root bash -e -c '
> +        if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
> +        source $stdenv/setup
> +        eval "$fakeRootCommands"
> +      '

This is being built with the local Nix, so it'd fail with 2.3, correct?
