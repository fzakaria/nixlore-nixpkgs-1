From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud29: init at 29.0.0, nextcloud27: 27.1.8 -> 27.1.9, nextcloud28: 28.0.4 -> 28.0.5
Date: Wed, 12 Jun 2024 13:48:41 +0000
Message-ID: <306595.rc1636500486@nixpkgs.nixlore.dev>
In-Reply-To: <306595.patch.23f73fb2e6e0@nixpkgs.nixlore.dev>
References: <306595@nixpkgs.nixlore.dev> <306595.patch.23f73fb2e6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306595#discussion_r1636500486
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -819,7 +819,8 @@ in {
>          ++ (optional (versionOlder cfg.package.version "25") (upgradeWarning 24 "22.11"))
>          ++ (optional (versionOlder cfg.package.version "26") (upgradeWarning 25 "23.05"))
>          ++ (optional (versionOlder cfg.package.version "27") (upgradeWarning 26 "23.11"))
> -        ++ (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"));
> +        ++ (optional (versionOlder cfg.package.version "28") (upgradeWarning 27 "24.05"))
> +        ++ (optional (versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11"));

As i am currently trying to upgrade a nextcloud server from 23.11 to 24.05 that warning feels a bit off as the defaults and the generated warning messages to not fit.

On `stateVersion` 24.05 we set a nextcloud29, but do not warn for having nextcloud29 available in 24.05 as default.

Also i have the feeling that the generated warning is not totally correct as its already including 24.11 information.


```
warning: Git tree '/home/shawn/dev/nix-configuration' is dirty
trace: warning: A legacy Nextcloud install (from before NixOS 24.11) may be installed.

After nextcloud28 is installed successfully, you can safely upgrade
to 29. The latest version available is Nextcloud29.

Please note that Nextcloud doesn't support upgrades across multiple major versions
(i.e. an upgrade from 16 is possible to 17, but not 16 to 18).

The package can be upgraded by explicitly declaring the service-option
`services.nextcloud.package`.
```

Be aware of the 24.11 in the warning.

Is that intended or a bug?
