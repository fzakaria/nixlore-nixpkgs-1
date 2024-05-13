From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-bisect-rustc: fix darwin build
Date: Mon, 13 May 2024 15:16:49 +0000
Message-ID: <311380.rc1598652197@nixpkgs.nixlore.dev>
In-Reply-To: <311380.patch.182513d55853@nixpkgs.nixlore.dev>
References: <311380@nixpkgs.nixlore.dev> <311380.patch.182513d55853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311380#discussion_r1598652197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix b/pkgs/development/tools/rust/cargo-bisect-rustc/default.nix
> @@ -23,41 +24,46 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    Security
> -  ];
> +  buildInputs =
> +    [ openssl ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration

This is the effective change which LGTM to me
