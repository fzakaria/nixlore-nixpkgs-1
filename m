From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.3.2 -> 0.4.0
Date: Fri, 24 Jan 2025 10:01:02 +0000
Message-ID: <375942.rc1928433386@nixpkgs.nixlore.dev>
In-Reply-To: <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
References: <375942@nixpkgs.nixlore.dev> <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375942#discussion_r1928433386
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -111,17 +104,10 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    [
> -      # This disables the plotly crate which fails to build because of the kaleido feature requiring
> -      # network access at build-time.
> -      # See https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2206085825
> -      "--no-default-features"
> -    ]
> -    ++ lib.optionals cudaSupport [ "--features=cuda" ]
> +    lib.optionals cudaSupport [ "--features=cuda" ]

Doesn't `buildRustPackage` accept `buildFeatures` as an argument? That should be more composable
