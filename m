From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.70 -> 5.71
Date: Fri, 05 Jan 2024 14:18:11 +0000
Message-ID: <277321.rc1442939500@nixpkgs.nixlore.dev>
In-Reply-To: <277321.rc1439076742@nixpkgs.nixlore.dev>
References: <277321@nixpkgs.nixlore.dev> <277321.rc1439076742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277321#discussion_r1442939500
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

How should that break things? This is a noop and the treewide change can be done in an extra commit.
