From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: deprecate strip
Date: Wed, 07 May 2025 12:34:32 +0000
Message-ID: <404512.rc2077523124@nixpkgs.nixlore.dev>
In-Reply-To: <404512.patch.98313e2b81c0@nixpkgs.nixlore.dev>
References: <404512@nixpkgs.nixlore.dev> <404512.patch.98313e2b81c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404512#discussion_r2077523124
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -132,13 +132,22 @@ let
>    initialRamdisk = pkgs.makeInitrdNG {
>      name = "initrd-${kernel-name}";
>      inherit (config.boot.initrd) compressor compressorArgs prepend;
> -    inherit (cfg) strip;

There's a `strip ? true` in `pkgs/build-support/kernel/make-initrd-ng.nix`, so this will do the opposite.

I think it makes more sense to propagate the `strip` argument removal into `pkgs/build-support/kernel/make-initrd-ng.nix` as well.
