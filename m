From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.24.3; nixos/stash: init
Date: Wed, 14 Feb 2024 19:44:42 +0000
Message-ID: <288428.rc1489978236@nixpkgs.nixlore.dev>
In-Reply-To: <288428.patch.28580476ee19@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev> <288428.patch.28580476ee19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428#discussion_r1489978236
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,116 @@
> [...]
> +      environment = {
> +        STASH_HOST = cfg.ip;
> +        STASH_PORT = toString cfg.port;
> +        STASH_GENERATED = "%S/stash/generated";
> +        STASH_METADATA = "%S/stash/metadata";
> +        STASH_CACHE = "%S/stash/cache";
> +      };
> +      preStart = ''mkdir -p -- "$STASH_GENERATED" "$STASH_METADATA" "$STASH_CACHE"'';

should this not be systemd tmpfile rules
