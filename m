From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dim: add missing darwin dependencies
Date: Mon, 13 May 2024 16:00:50 +0000
Message-ID: <311400.rc1598713733@nixpkgs.nixlore.dev>
In-Reply-To: <311400.patch.66e29fc72b48@nixpkgs.nixlore.dev>
References: <311400@nixpkgs.nixlore.dev> <311400.patch.66e29fc72b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311400#discussion_r1598713733
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
> @@ -66,9 +67,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  ] ++ lib.optional libvaSupport libva;
> +  buildInputs =
> +    [ sqlite ]
> +    ++ lib.optional stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.CoreServices
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ]

Actual fix, rest is formatting
