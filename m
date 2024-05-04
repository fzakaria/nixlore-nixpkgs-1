From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Sat, 04 May 2024 10:02:09 +0000
Message-ID: <277368.rc1589948093@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1548649468@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1548649468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1589948093
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,208 @@
> [...]
> +    };
> +    environmentFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = lib.mdDoc ''
> +        File containing environment variables to be passed to the mautrix-signal service,
> +        in which secret tokens can be specified securely by optionally defining a value for
> +        `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET`.

> To be more precise, I think this environment variable has been removed in both mautrix-signal and mautrix-whatsapp when they were rewritten in Go.

Never mind that, sorry, it's been awhile since setting this up. :) The service preStart is using envsubst to generate the final configuration, we only have to adjust the name and format to fit the new secret "map", which is needed because the secrets are now configured per domain. I'll look into it.
