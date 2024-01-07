From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Sun, 07 Jan 2024 09:43:31 +0000
Message-ID: <278984.rc1443970672@nixpkgs.nixlore.dev>
In-Reply-To: <278984.rc1443767233@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.rc1443767233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1443970672
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
> @@ -0,0 +1,59 @@
> [...]
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ birkb ];
> +    longDescription = ''
> +       DRBD is a software-based, shared-nothing, replicated storage solution
> +       mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
> +    '';
> +    broken = kernel.version == "6.5.13-bcachefs-unstable-2023-06-28";

`broken = !kernel.meta.broken;` is doing the job in a very generic way...

```
1 package marked as broken and skipped:
linuxKernel.packages.linux_testing_bcachefs.drbd

1 package blacklisted:
nixos-install-tools

23 packages built:
drbd linuxKernel.packages.linux_4_19.drbd linuxKernel.packages.linux_4_19_hardened.drbd linuxKernel.packages.linux_5_10.drbd linuxKernel.packages.linux_5_10_hardened.drbd linuxKernel.packages.linux_5_15.drbd linuxKernel.packages.linux_5_15_hardened.drbd linuxKernel.packages.linux_5_4.drbd linuxKernel.packages.linux_5_4_hardened.drbd linuxKernel.packages.linux_6_1.drbd linuxKernel.packages.linux_hardened.drbd linuxKernel.packages.linux_6_5.drbd linuxKernel.packages.linux_6_5_hardened.drbd linuxKernel.packages.linux_6_6.drbd linuxKernel.packages.linux_6_6_hardened.drbd linuxKernel.packages.linux_latest_libre.drbd linuxKernel.packages.linux_libre.drbd linuxKernel.packages.linux_lqx.drbd linuxKernel.packages.linux_xanmod.drbd linuxKernel.packages.linux_xanmod_latest.drbd linuxKernel.packages.linux_zen.drbd ocf-resource-agents pacemaker
```
