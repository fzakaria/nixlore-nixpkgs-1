From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 08:43:38 +0000
Message-ID: <332699.rc1758450223@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1757142897@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1757142897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758450223
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,242 @@
> [...]
> +            Type = "oneshot";
> +            DynamicUser = true;
> +            User = "taler-exchange-accounts";
> +          };
> +        };
> +      };
> +
> +    users.groups.${groupName} = { };

Without this, systemd fails to set up the runtimeDir, which I think is because the tmpfile service runs before the other services, so the group must be present by that time.
