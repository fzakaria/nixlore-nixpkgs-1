From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lasuite-meet: init
Date: Mon, 19 May 2025 18:53:10 +0000
Message-ID: <407742.rc2096311987@nixpkgs.nixlore.dev>
In-Reply-To: <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
References: <407742@nixpkgs.nixlore.dev> <407742.patch.15f71480e24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407742#discussion_r2096311987
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-meet.nix b/nixos/modules/services/web-apps/lasuite-meet.nix
> @@ -0,0 +1,443 @@
> [...]
> +      wants =
> +        (optional cfg.postgresql.createLocally "postgresql.service")
> +        ++ (optional cfg.redis.createLocally "redis-lasuite-meet.service");
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        ln -sf ${cfg.backendPackage}/share/static /var/lib/lasuite-meet/static

ln: failed to create symbolic link '/var/lib/lasuite-meet/static/static': Read-only file system
