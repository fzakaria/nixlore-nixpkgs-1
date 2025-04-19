From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 19 Apr 2025 19:47:45 +0000
Message-ID: <394621.rc2051566966@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2051566966
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,247 @@
> [...]
> +              proxyPass = "http://localhost:${toString cfg.port}";
> +            };
> +          };
> +        };
> +      };
> +    };
> +
> +    users.groups = {

It would be better to use DynamicUser rather than creating another system user. See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md#using-dynamicuser-for-declaring-users
