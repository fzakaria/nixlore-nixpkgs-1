From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 08:38:36 +0000
Message-ID: <322573.rc1671867522@nixpkgs.nixlore.dev>
In-Reply-To: <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.patch.5c5b65579976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671867522
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # non-linux platforms may experience errors
> +    # on certain subcommands due to this issue.
> +    lib.optional stdenv.isLinux autoPatchelfHook;
> +
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
> +  };

I think it'd be better to put this near the `src`, as the hashes will be near each other and it will be a bit harder to miss if in a future update this hash won't be updated. Also, it makes the diffs a bit smaller this way when the hashes are near each other.
