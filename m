From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Add phpPackage option
Date: Sat, 03 Aug 2024 11:37:58 +0000
Message-ID: <331887.rc1702714706@nixpkgs.nixlore.dev>
In-Reply-To: <331887.patch.4051d5da8e8c@nixpkgs.nixlore.dev>
References: <331887@nixpkgs.nixlore.dev> <331887.patch.4051d5da8e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331887#discussion_r1702714706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -205,6 +204,12 @@ in
>  
>        package = mkPackageOption pkgs "mediawiki" { };
>  
> +      # https://www.mediawiki.org/wiki/Compatibility
> +      phpPackage = (mkPackageOption pkgs "php" { }) // {
> +        default = if versionAtLeast cfg.package.version "1.42.0" then pkgs.php82 else pkgs.php81;
> +        defaultText = literalExpression ''if versionAtLeast cfg.package.version "1.42.0" then pkgs.php82 else pkgs.php81'';

cfg here should be replaced by config.services.mediawiki
