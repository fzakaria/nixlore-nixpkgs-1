From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Fri, 09 May 2025 21:27:29 +0000
Message-ID: <401281.rc2082521655@nixpkgs.nixlore.dev>
In-Reply-To: <401281.patch.9fb535843c65@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.patch.9fb535843c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2082521655
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -309,6 +309,9 @@ stdenv.mkDerivation (finalAttrs: {
>        directory = "vendor"
>        EOF
>      ''
> +    + ''
> +      export RUSTFLAGS="$RUSTFLAGS --remap-path-prefix ''${NIX_BUILD_TOP:-/build}=/build"

Should I comment why we use `$RUSTFLAGS` here, but `.cargo/config.toml` in the setup hook?
