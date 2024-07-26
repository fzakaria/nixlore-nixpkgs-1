From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 09:37:25 +0000
Message-ID: <324127.rc1692783322@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1692686320@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1692686320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692783322
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +        IMMICH_LOG_LEVEL = "verbose";
> +      };
> +      description = ''
> +        Extra configuration environment variables. Refer to the [documentation](https://immich.app/docs/install/environment-variables) for options tagged with 'server', 'api' or 'microservices'.
> +      '';
> +    };
> +    secretsFile = mkOption {
> +      type = types.nullOr types.path;

Ah, sorry forgot to link the discussion in https://github.com/NixOS/nixpkgs/pull/326306.

Yes that is the rationale. If you really wanted to explicitly pass a path, you can always just `toString` it.
