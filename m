From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/etc-overlay: make the etc overlay compatible with nixos-enter and nixos-install
Date: Wed, 11 Dec 2024 14:19:00 +0000
Message-ID: <364239.rc1880283691@nixpkgs.nixlore.dev>
In-Reply-To: <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
References: <364239@nixpkgs.nixlore.dev> <364239.patch.df7c405f3201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364239#discussion_r1880283691
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -15,6 +15,7 @@
>        system.activationScripts.etc = lib.stringAfter [
>          "users"
>          "groups"
> +        "specialfs"

This is needed so that we have /proc set up, since the activation script for the etc overlay needs to query the kernel for mounts.

Also /run, since we create the temporary mount points there.
