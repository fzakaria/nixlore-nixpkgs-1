From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matrix-sliding-sync: add dependency on matrix-synapse if running locally
Date: Sat, 04 Nov 2023 14:29:42 +0000
Message-ID: <265071.rc1382405950@nixpkgs.nixlore.dev>
In-Reply-To: <265071.rc1382398841@nixpkgs.nixlore.dev>
References: <265071@nixpkgs.nixlore.dev> <265071.rc1382398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265071#discussion_r1382405950
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-sliding-sync.nix b/nixos/modules/services/matrix/matrix-sliding-sync.nix
> @@ -80,8 +80,11 @@ in
> [...]
>      };
>  
> -    systemd.services.matrix-sliding-sync = {
> -      after = lib.optional cfg.createDatabase "postgresql.service";
> +    systemd.services.matrix-sliding-sync = rec {
> +      after =
> +        lib.optional cfg.createDatabase "postgresql.service"
> +        ++ lib.optional config.services.matrix-synapse.enable "matrix-synapse.service";

I'm not actually sure which exact service is required. I've chosen to depend on `matrix-synapse.service` because that's always present unlike `matrix-synapse.target` which only exists when using workers and this way the configuration becomes a bit simpler. This is also how other services declare their dependency on Synapse (see [mautrix-whatsapp](https://github.com/NixOS/nixpkgs/blob/fa804edfb7869c9fb230e174182a8a1a7e512c40/nixos/modules/services/matrix/mautrix-whatsapp.nix#L103) or [appservice-discord](https://github.com/NixOS/nixpkgs/blob/fa804edfb7869c9fb230e174182a8a1a7e512c40/nixos/modules/services/matrix/appservice-discord.nix#L103) for examples).
