From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: allow using switch-to-configuration-ng
Date: Tue, 27 May 2025 16:17:09 +0000
Message-ID: <411422.rc2109637121@nixpkgs.nixlore.dev>
In-Reply-To: <411422.patch.cfb57a62e4b1@nixpkgs.nixlore.dev>
References: <411422@nixpkgs.nixlore.dev> <411422.patch.cfb57a62e4b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411422#discussion_r2109637121
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-external-disk-image.nix b/nixos/tests/qemu-vm-external-disk-image.nix
> @@ -57,6 +57,10 @@ in
>        # with virtualisation.fileSystems.
>        virtualisation.fileSystems = lib.mkForce { };
>  
> +      # swith.enable can be set instead but
> +      # this acts as a test for switch-to-configuration-ng with qemu-vm
> +      system.switch.enableNg = true;

https://github.com/NixOS/nixpkgs/blob/a7485af7d504540d9c82ef3e9ac1da1c8f75280a/nixos/modules/system/activation/switchable-system.nix#L20 `system.switch.enable` should be true by default, I am not sure why this error occured
