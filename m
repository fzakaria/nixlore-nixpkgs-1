From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.70 -> 5.71
Date: Mon, 01 Jan 2024 19:47:04 +0000
Message-ID: <277321.rc1439076742@nixpkgs.nixlore.dev>
In-Reply-To: <277321.patch.95a4f83dbbdd@nixpkgs.nixlore.dev>
References: <277321@nixpkgs.nixlore.dev> <277321.patch.95a4f83dbbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277321#discussion_r1439076742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27737,13 +27737,12 @@ with pkgs;
> [...]
> -  bluez5-experimental = callPackage ../os-specific/linux/bluez {
> +  bluez-experimental = bluez.override {
>      withExperimental = true;
>    };
>  
> -  bluez = bluez5;
> +  bluez5 = bluez;
> +  bluez5-experimental = bluez-experimental;

Shouldn't those be moved to aliases.nix and be removed from the tree?
