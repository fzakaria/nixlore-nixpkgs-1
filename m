From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Sun, 05 Apr 2026 16:45:02 +0000
Message-ID: <404187.rc3037081274@nixpkgs.nixlore.dev>
In-Reply-To: <404187.patch.67b58e3a5873@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev> <404187.patch.67b58e3a5873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#discussion_r3037081274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -15,6 +15,27 @@ let
> [...]
> +            if settings.server.basicAuthEnabled then "$TACHIDESK_SERVER_BASIC_AUTH_PASSWORD" else null;
> +        }
> +      )
> +      (lib.filterAttrsRecursive (_: x: x != null))
> +    ]
> +  );
> +
> +  is2605 = lib.versionAtLeast config.system.stateVersion "26.05";

```suggestion
  isAtLeast2605 = lib.versionAtLeast config.system.stateVersion "26.05";
```
