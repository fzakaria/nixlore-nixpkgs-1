From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Sat, 29 Jun 2024 09:01:50 +0000
Message-ID: <317397.rc1659674517@nixpkgs.nixlore.dev>
In-Reply-To: <317397.rc1628470391@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.rc1628470391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1659674517
X-GitHub-Login: Ma27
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

> a lot since the package.nix file now is very clean and easy to read

and the way it was before isn't? This is a pretty common pattern in nixpkgs fwiw.

Also, the consequence is the plain ugly solution with `overrideAttrs`: now we're messing around with derivation-level attributes instead of having a clear interface for building Nextcloud derivations.

> where we could define the overrides for the old version 28?

See https://github.com/NixOS/nixpkgs/blob/5ea6f34ee541b37e8a5abe4d7259dfbd8b8170af/pkgs/by-name/README.md?plain=1#L124

A structure outside of by-name is used even then.
