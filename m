From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solana-agave: init at 2.1.21
Date: Mon, 21 Apr 2025 17:43:34 +0000
Message-ID: <394782.rc2052766909@nixpkgs.nixlore.dev>
In-Reply-To: <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
References: <394782@nixpkgs.nixlore.dev> <394782.patch.51ccfe27916a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394782#discussion_r2052766909
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  # solution would be to commit the file to the repo fork (replacing the softlink).
> +  cargoPatches = [
> +    ./crossbeam-epoch.patch
> +    ./qualifier_attr-dep.patch
> +  ];
> +
> +  # If set, always finds OpenSSL in the system, even if the vendored feature is enabled.
> +  OPENSSL_NO_VENDOR = 1;

The `meta` attribute is usually the last attribute in the file. Please move `cargoPatches` near the Cargo stuff up there.

The `OPENSSL_NO_VENDOR` should be under `env` attribute.
