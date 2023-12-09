From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Sat, 09 Dec 2023 16:43:07 +0000
Message-ID: <261702.rc1421482054@nixpkgs.nixlore.dev>
In-Reply-To: <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev> <261702.patch.0a37316d6cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#discussion_r1421482054
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -190,13 +190,8 @@ in {
> [...]
> -      type = types.package;
> -      relatedPackages = [ "php81" "php82" ];
> -      defaultText = "pkgs.php";
> -      description = lib.mdDoc ''
> -        PHP package to use for Nextcloud.
> -      '';
> +    phpPackage = mkPackageOption pkgs "php" {
> +      example = "php82";

`relatedPackages` and the metadata associated with it is effectively thrown out of the manual now that such an option is recommended, correct?
