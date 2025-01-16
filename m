From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Thu, 16 Jan 2025 19:58:02 +0000
Message-ID: <374132.rc1919127762@nixpkgs.nixlore.dev>
In-Reply-To: <374132.rc1917306228@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.rc1917306228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1919127762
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

The top-level Redis options will still be respected by this, and users would be able to set other options for this specific server
