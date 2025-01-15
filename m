From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:40:35 +0000
Message-ID: <374132.rc1917306228@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917306228
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/vencloud.nix b/nixos/tests/web-servers/vencloud.nix
> @@ -0,0 +1,28 @@
> [...]
> +      services.vencloud = {
> +        enable = true;
> +        settings = {
> +          REDIS_URL = "redis://redis:vencloud@localhost:6379";
> +        };
> +      };
> +
> +      services.redis.servers."vencloud-redis" = {

If a Redis backend is required, we should be setting that up alongside the systemd service and configuring `settings.REDIS_URL` automatically (unless the user specifies otherwise). This is especially important for ensuring that the database has actually started prior to the service
