From: "apt-install-coffee" <apt-install-coffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: fix cargoSetupHook for cross-compiling
Date: Mon, 20 Jan 2025 01:20:30 +0000
Message-ID: <374220.rc1921686867@nixpkgs.nixlore.dev>
In-Reply-To: <374220.rc1918047918@nixpkgs.nixlore.dev>
References: <374220@nixpkgs.nixlore.dev> <374220.rc1918047918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374220#discussion_r1921686867
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -67,11 +67,11 @@
>          cargoConfig = ''
>            [target."${stdenv.buildPlatform.rust.rustcTarget}"]
>            "linker" = "${rust.envVars.ccForBuild}"
> -          ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
> -            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
> -            "linker" = "${rust.envVars.ccForHost}"
> +          ${lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
> +          [target."${stdenv.targetPlatform.rust.rustcTarget}"]

> `[target."${stdenv.targetPlatform.rust.rustcTarget}"]` is almost certainly wrong. Rust and nixpkgs use different terminology, so Rust's target is our hostPlatform, and the previous line was correct.

@yuyuyureka If the correct nixpkgs solution here is to have cargoSetupHook inherit it's caller's stdenv so that hostPlatform.rust.rustcTarget == aarch64-unknown-linux-musl for this example, that's fine but I am not sure what that implementation looks like in nix.

However, seeing as the 'cargo' used here is part of what is traditionally the build toolchain (buildPlatform == hostPlatform != targetPlatform), I would have thought referring to "aarch64-unknown-linux-musl" as the output of targetPlatform is exactly the correct terminology?
