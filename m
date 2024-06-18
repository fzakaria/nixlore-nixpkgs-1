From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: prefer 'umask' over 'chmod'
Date: Tue, 18 Jun 2024 22:10:20 +0000
Message-ID: <312516.rc1645153038@nixpkgs.nixlore.dev>
In-Reply-To: <312516.patch.615d19beb306@nixpkgs.nixlore.dev>
References: <312516@nixpkgs.nixlore.dev> <312516.patch.615d19beb306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312516#discussion_r1645153038
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -292,9 +291,12 @@ in
> [...]
>              unitConfig.DefaultDependencies = false; # needed to prevent a cycle
> -            serviceConfig.Type = "oneshot";
> -            serviceConfig.RemainAfterExit = sw.randomEncryption.enable;
> -            serviceConfig.ExecStop = optionalString sw.randomEncryption.enable "${pkgs.cryptsetup}/bin/cryptsetup luksClose ${sw.deviceName}";
> +            serviceConfig = {
> +              Type = "oneshot";
> +              RemainAfterExit = sw.randomEncryption.enable;
> +              UMask = "0177";

Strips user exec and all rights from group and world.
