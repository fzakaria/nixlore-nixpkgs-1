From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Sun, 05 May 2024 11:58:48 +0000
Message-ID: <277368.rc1590292417@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1590284526@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1590284526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1590292417
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,245 @@
> [...]
> +
> +    environmentFile = lib.mkOption {
> +      type = lib.types.nullOr lib.types.path;
> +      default = null;
> +      description = ''
> +        File containing environment variables to be passed to the mautrix-signal service,
> +        in which secret tokens can be specified securely by optionally defining a value for
> +        `MAUTRIX_SIGNAL_BRIDGE_LOGIN_SHARED_SECRET`.

Applied your suggestion and added a hint that the `homeserver.domain` will be used as key inside the shared secret map in this case. Thanks!
