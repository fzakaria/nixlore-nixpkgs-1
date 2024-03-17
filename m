From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Sun, 17 Mar 2024 22:43:01 +0000
Message-ID: <296049.rc1527631481@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1527606533@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1527606533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1527631481
X-GitHub-Login: SuperSandro2000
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

More importantly they should be using tmpfiles.d
