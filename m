From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 14:47:37 +0000
Message-ID: <399627.rc2050731488@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2049799792@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2049799792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050731488
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,86 @@
> [...]
> +        type = lib.types.str;
> +        description = "The URL that livekit runs on, prefixed with `ws://` or `wss://` (recommended).";
> +      };
> +
> +      keyFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = ''
> +          Path to a file showing LiveKit keys, where you must declare some of: `LIVEKIT_KEY`, `LIVEKIT_SECRET`, `LIVEKIT_KEY_FROM_FILE`, `LIVEKIT_SECRET_FROM_FILE`, and/or `LIVEKIT_KEY_FILE`.

We can keep it this way, but I would recommend renaming the option to `environmentFile` in that case.

The `livekitKeyFile`/`livekitSecretFile` options are more aligned with secret management tools like [sops-nix](https://github.com/Mic92/sops-nix) or [agenix](https://github.com/ryantm/agenix), which are very popular in this community.
