From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc-overlay: avoid rebuilding the initrd every time the etc contents change
Date: Wed, 16 Oct 2024 09:29:28 +0000
Message-ID: <340722.rc1802731162@nixpkgs.nixlore.dev>
In-Reply-To: <340722.rc1797781346@nixpkgs.nixlore.dev>
References: <340722@nixpkgs.nixlore.dev> <340722.rc1797781346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340722#discussion_r1802731162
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

If we want to avoid the additional service, I think the best way would be to bind mount /sysroot/nix to /nix in initrd, in that case we can just have `what = /nixos-closure/etc-metadata-image` and the path can be correctly normalised. Does that sound like a good solution to you?
I will probably do that in a follow-up PR then, to avoid more discussion here.
