From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-init: refactor with nixfmt-rfc-style, passthru.tests.version and removing darwin sdk
Date: Fri, 22 Nov 2024 12:13:21 +0000
Message-ID: <356985.rc1853823478@nixpkgs.nixlore.dev>
In-Reply-To: <356985.patch.ee2d6d1ea425@nixpkgs.nixlore.dev>
References: <356985@nixpkgs.nixlore.dev> <356985.patch.ee2d6d1ea425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356985#discussion_r1853823478
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
> @@ -45,18 +48,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      zstd
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +    ];

Fwiw these should no longer be required now that the darwin SDKs are included by default, if you want to try removing these.
