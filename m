From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Thu, 15 Jan 2026 23:54:04 +0000
Message-ID: <423686.rc2696377543@nixpkgs.nixlore.dev>
In-Reply-To: <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.patch.86ddd02500ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2696377543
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

After the update it seems like this hash is invalid:
```console
error: hash mismatch in fixed-output derivation '/nix/store/shp4np57fi509732a3iy2zk17plnv4a5-turborepo-remote-cache-pnpm-deps.drv':
        likely URL: (unknown)
         specified: sha256-X845xF8kgQlQCvEE4hr5xxm71NjPWKtgI6doZ9vsEbE=
            got:    sha256-i8kXC9bRit9S1TPV9uixCkkn3KahRu/hhBeDyHm6MBc=
```
