From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: set up base directories & override.config.php with tmpfiles
Date: Sat, 13 Jan 2024 11:45:40 +0000
Message-ID: <280600.rc1451468950@nixpkgs.nixlore.dev>
In-Reply-To: <280600.rc1451043324@nixpkgs.nixlore.dev>
References: <280600@nixpkgs.nixlore.dev> <280600.rc1451043324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280600#discussion_r1451468950
X-GitHub-Login: Ma27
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

This is not the relevant part though: the symlink is always refreshed when tmpfiles. This is because I realized that neither phpfpm nor nextcloud-setup were restarted on a config change.
