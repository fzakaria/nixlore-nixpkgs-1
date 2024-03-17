From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 20:13:17 +0000
Message-ID: <296049.rc1527606533@nixpkgs.nixlore.dev>
In-Reply-To: <296049.patch.63e1939ae629@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.patch.63e1939ae629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527606533
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
> @@ -0,0 +1,218 @@
> [...]
> +    systemd.services.phpfpm-kimai = {
> +      restartTriggers = [ kimaiDrv ];
> +      # these preStart scripts run as root
> +      preStart = ''
> +        mkdir -p /var/lib/kimai/var/log
> +        mkdir -p /var/lib/kimai/var/cache
> +        mkdir -p /var/lib/kimai/var/data
> +        mkdir -p /var/lib/kimai/var/plugins

These paths should be configurable so people can host multiple instances of it or use non-standard locations.
