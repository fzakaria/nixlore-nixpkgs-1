From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.limine.bios: init
Date: Fri, 23 May 2025 09:07:34 +0000
Message-ID: <391368.rc2104166599@nixpkgs.nixlore.dev>
In-Reply-To: <391368.patch.cda517e58881@nixpkgs.nixlore.dev>
References: <391368@nixpkgs.nixlore.dev> <391368.patch.cda517e58881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391368#discussion_r2104166599
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1128,6 +1161,9 @@ in
>        `useBootLoader` useless. You might want to disable one of those options.
>      '';
>  
> +    # Install Limine on the bootloader device
> +    boot.loader.limine.biosDevice = cfg.bootLoaderDevice;

I initially thought to make it conditional, but this wouldn't have had an effect anyway if limine is disabled.
