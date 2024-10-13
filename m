From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Sun, 13 Oct 2024 22:21:46 +0000
Message-ID: <340722.rc1798603565@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781346@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1798603565
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -34,11 +34,28 @@
>          mounts = [
>            {
>              where = "/run/etc-metadata";
> -            what = "/sysroot${config.system.build.etcMetadataImage}";
> +            what = "/tmp/etc-metadata-image";

That doesn't actually work because we don't have `/nix` in initrd, so the symlink in the toplevel appears to be broken from inside the initrd. We need to chroot into `/sysroot` in order for the symlinks inside the nix store to work, which is why we have the service where we run realpath inside a chroot to find the right path in the nix store.
