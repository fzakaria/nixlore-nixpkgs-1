From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: force enable switch-to-configuration when installing bootloader
Date: Thu, 12 Sep 2024 07:52:58 +0000
Message-ID: <341288.rc1756329989@nixpkgs.nixlore.dev>
In-Reply-To: <341288.patch.5cef27817088@nixpkgs.nixlore.dev>
References: <341288@nixpkgs.nixlore.dev> <341288.patch.5cef27817088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341288#discussion_r1756329989
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1264,6 +1266,7 @@ in
>          (isEnabled "OVERLAY_FS")
>        ];
>  
> +    system.switch.enable = lib.mkIf shouldInstallBootloader true;

Would it not be better to put this where you turned off `system.switch.enable`?
Since the default value is `true`, It's not clear why this would be needed at all.
