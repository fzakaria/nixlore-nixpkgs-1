From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Thu, 28 Nov 2024 22:26:39 +0000
Message-ID: <359365.rc1862728649@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.538efe32631b@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.538efe32631b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1862728649
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -71,11 +79,38 @@ in
> [...]
> +    boot.growPartition = true;
> +    boot.loader.grub = rec {
> +      efiSupport = (cfg.vmGeneration == "v2");
> +      device = if efiSupport then "nodev" else "/dev/sda";
> +      efiInstallAsRemovable = efiSupport;
> +      font = null;
> +      splashImage = null;
> +      extraConfig = lib.mkIf (!efiSupport) ''

The below needs explanatory comments, you might use the ones I provided in https://github.com/NixOS/nixpkgs/pull/333508#discussion_r1857498306.
