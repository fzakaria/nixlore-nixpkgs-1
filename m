From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spago-legacy: 0.21.0 -> 0.21.1, rename from spago
Date: Sun, 28 Sep 2025 11:25:34 +0000
Message-ID: <324944.rc2385519278@nixpkgs.nixlore.dev>
In-Reply-To: <324944.patch.a404f73e5f60@nixpkgs.nixlore.dev>
References: <324944@nixpkgs.nixlore.dev> <324944.patch.a404f73e5f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324944#discussion_r2385519278
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago-legacy/update.sh b/pkgs/development/tools/purescript/spago-legacy/update.sh
> @@ -1,10 +1,10 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts -I nixpkgs=.
> +#!nix-shell -i bash -p curl jq haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts nixfmt -I nixpkgs=.

Similar to other scripts, we should `nixfmt` to be available via the dev shell, so not add it here.

Otherwise, this is not the same thing that is run in CI, which runs via `treefmt` and theoretically carries *configuration* as well.
