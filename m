From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drbd driver: 9.2.7 -> 9.2.8
Date: Sun, 21 Apr 2024 17:55:38 +0000
Message-ID: <305563.rc1573869305@nixpkgs.nixlore.dev>
In-Reply-To: <305563.patch.e475ed648e5d@nixpkgs.nixlore.dev>
References: <305563@nixpkgs.nixlore.dev> <305563.patch.e475ed648e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305563#discussion_r1573869305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -41,6 +41,16 @@ stdenv.mkDerivation rec {
> [...]
> +  postFixup = ''
> +    xz --compress -6 --threads=0 $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/drbd.ko
> +    xz --compress -6 --threads=0 $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/drbd_transport_tcp.ko
> +    xz --compress -6 --threads=0 $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/drbd_transport_lb-tcp.ko
> +    xz --compress -6 --threads=0 $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/drbd_transport_rdma.ko
> +    ${lib.optionalString (lib.versionOlder kernel.version "6.4") ''
> +      xz --compress -6 --threads=0 $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/handshake.ko
> +    ''}

```suggestion
    for ko in $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd/*.ko; do
      xz --compress -6 --threads=0 $ko
    done
```
