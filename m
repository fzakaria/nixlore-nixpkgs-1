From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.41.1 -> 0.42.0
Date: Tue, 22 Oct 2024 19:17:03 +0000
Message-ID: <350365.rc1811259224@nixpkgs.nixlore.dev>
In-Reply-To: <350365.patch.a06599d7be36@nixpkgs.nixlore.dev>
References: <350365@nixpkgs.nixlore.dev> <350365.patch.a06599d7be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350365#discussion_r1811259224
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -101,7 +101,7 @@ rustPlatform.buildRustPackage {
>    # Rust 1.80.0 introduced the unexepcted_cfgs lint, which requires crates to allowlist custom cfg options that they inspect.
>    # Upstream is working on fixing this in https://github.com/vectordotdev/vector/pull/20949, but silencing the lint lets us build again until then.
>    # TODO remove when upgrading Vector
> -  RUSTFLAGS = "--allow unexpected_cfgs";
> +  RUSTFLAGS = "--allow unexpected_cfgs --allow dependency_on_unit_never_type_fallback --allow dead_code";

I believe the `--allow unexpected_cfgs` flag can be removed now, https://github.com/vectordotdev/vector/commit/31dc38f2126d94f1ff7800c82fd0b67cf7e5dfa9 is in vector v0.42.0.
