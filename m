From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Sat, 04 May 2024 09:44:45 +0000
Message-ID: <277368.rc1589943879@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1548649468@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1548649468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1589943879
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

I double checked myself and I think you are correct. The [docs](https://docs.mau.fi/bridges/general/double-puppeting.html) only reference the YAML way of configuring this, which is also what I'm using on my own server. I originally copied this over from the mautrix-whatsapp module, but I ran into the same issue there and had to put the secret into the config attribute set instead. Maybe @frederictobiasc (the maintainer of the mautrix-whatsapp module) can shine some light on this?
