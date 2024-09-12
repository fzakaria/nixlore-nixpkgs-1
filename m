From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: force enable switch-to-configuration when installing bootloader
Date: Thu, 12 Sep 2024 09:09:53 +0000
Message-ID: <341288.rc1756462133@nixpkgs.nixlore.dev>
In-Reply-To: <341288.rc1756329989@nixpkgs.nixlore.dev>
References: <341288@nixpkgs.nixlore.dev> <341288.rc1756329989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341288#discussion_r1756462133
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1264,6 +1266,7 @@ in
>          (isEnabled "OVERLAY_FS")
>        ];
>  
> +    system.switch.enable = lib.mkIf shouldInstallBootloader true;

You could have `system.switch.enable = false` in your config and try to build a VM out of it, and it would fail the same way.
