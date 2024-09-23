From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Mon, 23 Sep 2024 15:16:16 +0000
Message-ID: <342521.rc1771656438@nixpkgs.nixlore.dev>
In-Reply-To: <342521.rc1769542487@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.rc1769542487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1771656438
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -862,7 +862,8 @@ in {
>                `pkgs.nextcloud`.
>              ''
>            else if versionOlder stateVersion "24.05" then nextcloud27
> -          else nextcloud29
> +          else if versionOlder stateVersion "24.11" then nextcloud28
> +          else nextcloud30

I would like to keep the default package version, it will help automatically upgrade major Nextcloud version on new state versions
