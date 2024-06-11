From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-network: run DHCP in the background to increase its resiliency
Date: Tue, 11 Jun 2024 21:55:28 +0000
Message-ID: <307035.rc1635521664@nixpkgs.nixlore.dev>
In-Reply-To: <307035.patch.fc54f3f7dc3d@nixpkgs.nixlore.dev>
References: <307035@nixpkgs.nixlore.dev> <307035.patch.fc54f3f7dc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307035#discussion_r1635521664
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
> @@ -144,13 +144,15 @@ in
> [...]
> +          udhcpc --quit -i $iface -O staticroutes --script ${udhcpcScript} ${udhcpcArgs} &
>          done
>        ''
>  
>        + cfg.postCommands));
>  
>      boot.initrd.postMountCommands = mkIf (cfg.flushBeforeStage2 && !config.boot.initrd.systemd.enable) ''
> +      pkill udhcpc

I finally had some time to test it. It turns out that the boot process must kill any processes that are still running as I didn't need any kill statement at all. When the normal system finished booting, there was no udhcpc process.
