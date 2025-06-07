From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: specify withUdev when overriding the package for no udev
Date: Sat, 07 Jun 2025 13:56:48 +0000
Message-ID: <414724.rc2133849371@nixpkgs.nixlore.dev>
In-Reply-To: <414724.patch.63eb46dcd5bd@nixpkgs.nixlore.dev>
References: <414724@nixpkgs.nixlore.dev> <414724.patch.63eb46dcd5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414724#discussion_r2133849371
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -6,7 +6,14 @@
> [...]
>  
> -  dhcpcd = if !config.boot.isContainer then pkgs.dhcpcd else pkgs.dhcpcd.override { udev = null; };
> +  dhcpcd =
> +    if !config.boot.isContainer then
> +      pkgs.dhcpcd
> +    else
> +      pkgs.dhcpcd.override {
> +        udev = null;

Is this still needed?
