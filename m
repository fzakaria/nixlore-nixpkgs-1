From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: allow customizing Cargo features
Date: Thu, 10 Dec 2026 13:25:14 +0000
Message-ID: <598625.rc4872993221@nixpkgs.nixlore.dev>
In-Reply-To: <598625.rc4864561052@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev> <598625.rc4864561052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625#discussion_r4872993221
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210132514.SahFTZmEd48ZO0CtanWoIMuhVn8lnpJZ7zhVJsQhzxg@z>

> diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
> @@ -24,8 +24,20 @@
> [...]
>  
> +assert lib.assertMsg (
> +  withDefaultFeatures -> (withKafka && withJemalloc)
> +) "vector: withKafka and withJemalloc cannot be disabled when withDefaultFeatures is true";
> +
> +let
> +  inherit (stdenv.hostPlatform) isLinux isDarwin;
> +in

Gave that a try, but feature-name matching misses too much. In `Cargo.toml`, `dep:rdkafka` is also pulled in via `sources-logs`, `sinks-logs`, `sinks-metrics` (plus `sources`/`sinks`), and `tikv-jemallocator` comes in through `default-cmake`, `default-musl`, and every `target-*` feature. Hit any of those and `withKafka`/`withJemalloc` stay false, silently falling back to bundled static libs. Keeping that mapping in sync with upstream isn't really worth it.

Left `buildInputs` and `CARGO_FEATURE_DYNAMIC_LINKING` as-is instead. Unused inputs don't leak into the runtime closure anyway (minimal build is still 89.4 MiB, no `rdkafka`, `cyrus_sasl`, or `jemalloc` in `nix-store -qR`), so the change is just passing `buildNoDefaultFeatures` and `buildFeatures`.
