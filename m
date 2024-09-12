From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 12 Sep 2024 15:48:06 +0000
Message-ID: <332699.rc1757142897@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2300658126@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2300658126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1757142897
X-GitHub-Login: asymmetric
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

This might be unnecessary since you use `DynamicUser`. From `man systemd.exec`:

> When used in conjunction with DynamicUser= the user/group name specified is dynamically allocated at the time the service is started, and released at the time the service is stopped — unless it is already allocated statically (see below). If DynamicUser= is not used the specified user and group must have been created statically in the user database no later than the moment the service is started, for example using the sysusers.d(5) facility, which is applied at boot or package install time. If the user does exist by then program invocation will fail.

Or do you need the group before the service is started/after it's stopped?
