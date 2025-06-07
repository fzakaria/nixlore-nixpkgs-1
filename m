From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: specify withUdev when overriding the package for no udev
Date: Sat, 07 Jun 2025 14:24:23 +0000
Message-ID: <414724.rc2133862126@nixpkgs.nixlore.dev>
In-Reply-To: <414724.rc2133849371@nixpkgs.nixlore.dev>
References: <414724@nixpkgs.nixlore.dev> <414724.rc2133849371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414724#discussion_r2133862126
X-GitHub-Login: 7c6f434c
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

I honestly left it for robustness against silent regressions. But you are right, the impact of accidentally linking udev is probably not worth worrying about.
