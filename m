From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.70 -> 5.71
Date: Sat, 06 Jan 2024 04:42:32 +0000
Message-ID: <277321.rc1443617639@nixpkgs.nixlore.dev>
In-Reply-To: <277321.rc1439076742@nixpkgs.nixlore.dev>
References: <277321@nixpkgs.nixlore.dev> <277321.rc1439076742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277321#discussion_r1443617639
X-GitHub-Login: AndersonTorres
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

By default ofborg emits an error, since it ignores aliases.nix.

Further I prefer to do this "retirement" - which includes rewriting the occurrences of `bluez5` in the Nixpkgs tree as a whole - when this modification arrives on master branch, avoiding cluttering the staging with thing that don't mass-rebuild.
