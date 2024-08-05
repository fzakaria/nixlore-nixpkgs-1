From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Add phpPackage option
Date: Mon, 05 Aug 2024 01:36:08 +0000
Message-ID: <331887.rc1703450514@nixpkgs.nixlore.dev>
In-Reply-To: <331887.rc1702714706@nixpkgs.nixlore.dev>
References: <331887@nixpkgs.nixlore.dev> <331887.rc1702714706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331887#discussion_r1703450514
X-GitHub-Login: randomnetcat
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

Fixed. Thanks!
