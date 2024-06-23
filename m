From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Sun, 23 Jun 2024 11:31:00 +0000
Message-ID: <317397.rc1650051236@nixpkgs.nixlore.dev>
In-Reply-To: <317397.rc1628470391@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.rc1628470391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1650051236
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10892,20 +10892,24 @@ with pkgs;
> [...]
>  
> -  inherit (callPackages ../servers/nextcloud {})
> -    nextcloud27 nextcloud28 nextcloud29;
> -
> -  nextcloud27Packages = callPackage ../servers/nextcloud/packages {
> -    apps = lib.importJSON ../servers/nextcloud/packages/27.json;
> +  nextcloud29 = nextcloud;
> +  nextcloud28 = nextcloud.overrideAttrs rec {

I like the Nextcloud package in `pkgs/by-name/ne/nextcloud` a lot since the `package.nix` file now is very clean and easy to read. Is there any other place where we could define the overrides for the old version 28?
