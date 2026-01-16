From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Fri, 16 Jan 2026 00:25:08 +0000
Message-ID: <423686.rc2696432661@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2696377543@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2696377543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2696432661
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    hash = "sha256-ySMZZ9rhVNkoJzz9g1ZxfnL67xGjN2WbirINJMKQqN4=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_10;
> +    fetcherVersion = 3;
> +    hash = "sha256-X845xF8kgQlQCvEE4hr5xxm71NjPWKtgI6doZ9vsEbE=";

Probably you had something else in your Nix store with that hash and you didn't notice the failure. For fixed-output derivations it doesn't matter if other variables like `pname`, `src`, or `version` has changed if it already has a hash. When it doesn't exist in the store, it gets built and at the end it will compare the hash, if it exists in the store it will use that path and doesn't verify the hash.

For simple package bumps you can use `nix-update -u turborepo-remote-cache` that bumps the version and updates all the hashes automatically.
