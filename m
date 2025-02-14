From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 08:11:03 +0000
Message-ID: <381975.rc1955716281@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955716281
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,47 +1,54 @@
> [...]
> +    ++ lib.optionals withTruststore [
> +      python3Packages.truststore
> +    ]
> +    ++ lib.optionals withDeltaUpdates [
> +      python3Packages.cbor2
> +      python3Packages.pyzstd
> +      python3Packages.xxhash
> +    ];

It might be worth using `with python3Packages` at this point
