From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:41:46 +0000
Message-ID: <374132.rc1917308293@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917308293
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/vencloud.nix b/nixos/tests/web-servers/vencloud.nix
> @@ -0,0 +1,28 @@
> [...]
> +        enable = true;
> +        openFirewall = true;
> +      };
> +    };
> +
> +    testScript = ''
> +      server.start()
> +      server.wait_for_unit("vencloud.service" "vencloud-redis.service")

```suggestion
      server.wait_for_unit("vencloud.service")
```
If the above is implemented, we shouldn't need to wait for both of these as the Redis service will be a dependency of the primary one
