From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Wed, 05 Jun 2024 10:03:56 +0000
Message-ID: <317397.rc1627417929@nixpkgs.nixlore.dev>
In-Reply-To: <317397.patch.9e03c08fc7ff@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.patch.9e03c08fc7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1627417929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -811,31 +777,9 @@ in {
> [...]
> -          Please migrate your configuration to config.services.nextcloud.poolSettings.
> -        '')
> -        ++ (optional (versionOlder cfg.package.version "25") (upgradeWarning 24 "22.11"))
> -        ++ (optional (versionOlder cfg.package.version "26") (upgradeWarning 25 "23.05"))
> -        ++ (optional (versionOlder cfg.package.version "27") (upgradeWarning 26 "23.11"))
> -        ++ (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"))
> +      in (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"))
>          ++ (optional (versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11"));

```suggestion
      in optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05")
        ++ optional (versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11");
```
