From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tests: don't include switch-to-configuration in DUT by default
Date: Sun, 08 Sep 2024 11:39:11 +0000
Message-ID: <340445.rc1749199328@nixpkgs.nixlore.dev>
In-Reply-To: <340445.patch.8a41d0f9923e@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev> <340445.patch.8a41d0f9923e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445#discussion_r1749199328
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -31,6 +31,9 @@ let
>          # To ensure that we can rebuild the grub configuration on the nixos-rebuild
>          system.extraDependencies = with pkgs; [ stdenvNoCC ];
>  
> +        # We need switch-to-configuration on the target
> +        system.switch.enableNg = true;

This should be `system.switch.enable = true;`; `enableNg` will probably go away.
