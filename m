From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: set up base directories & override.config.php with tmpfiles
Date: Sat, 13 Jan 2024 00:10:21 +0000
Message-ID: <280600.rc1451043324@nixpkgs.nixlore.dev>
In-Reply-To: <280600.patch.90787dbe89db@nixpkgs.nixlore.dev>
References: <280600@nixpkgs.nixlore.dev> <280600.patch.90787dbe89db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280600#discussion_r1451043324
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -808,107 +898,23 @@ in {
> [...]
> +      ];
>  
>        systemd.services = {
>          # When upgrading the Nextcloud package, Nextcloud can report errors such as
>          # "The files of the app [all apps in /var/lib/nextcloud/apps] were not replaced correctly"
>          # Restarting phpfpm on Nextcloud package update fixes these issues (but this is a workaround).
> -        phpfpm-nextcloud.restartTriggers = [ webroot ];
> +        phpfpm-nextcloud.restartTriggers = [ webroot overrideConfig ];

i really hope this is what was needed in the end :)
