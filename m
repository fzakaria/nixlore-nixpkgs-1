From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.jsaddle-warp: fix build and tests
Date: Mon, 02 Jun 2025 21:25:23 +0000
Message-ID: <413334.rc2122187602@nixpkgs.nixlore.dev>
In-Reply-To: <413334.patch.068ae71a175a@nixpkgs.nixlore.dev>
References: <413334@nixpkgs.nixlore.dev> <413334.patch.068ae71a175a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413334#discussion_r2122187602
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1645,16 +1645,7 @@ with haskellLib;
> [...]
> -      # https://github.com/ghcjs/jsaddle/pull/158
> -      (fetchpatch {
> -        url = "https://github.com/ghcjs/jsaddle/commit/3a5648dd2e326c589170b58af711c72ab2a10a84.patch";
> -        relative = "jsaddle-warp";
> -        sha256 = "sha256-Eqm/oFRvQsAWtmd/Q1m25lOlcYB+j4bJ27t43CzZpHo=";
> -      })
> -      (dontCheck super.jsaddle-warp);
> +  jsaddle-warp = addTestToolDepends [ pkgs.nodejs ] super.jsaddle-warp;

Is the remainder now something that should go to `configuration-nix.nix`, because it's a permanent thing?
