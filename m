From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix static compilation
Date: Sun, 26 May 2024 12:59:37 +0000
Message-ID: <314824.rc1615187793@nixpkgs.nixlore.dev>
In-Reply-To: <314824.rc1615173222@nixpkgs.nixlore.dev>
References: <314824@nixpkgs.nixlore.dev> <314824.rc1615173222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314824#discussion_r1615187793
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -65,6 +65,19 @@ in stdenv.mkDerivation {
> [...]
> +  # Ensure Rust compiles for the right target
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTarget;
> +
> +  # Cargo won't compile to target/release but to target/<RUST_TARGET>/release when a target is
> +  # explicitly defined. The build-system however expects target/release. Hence we just symlink from
> +  # the latter to the former.
> +  preBuild = ''
> +    mkdir --parent -- rustybits/target/release

That may be true to some degree, but I wouldn't know where the threshold is to start using long args then. So implementing the "well understood, hence shorten" policy to me is undecidable in many instances. Hence instead of implementing a policy once in a while potentially inconsistent with others, I prefer always to use the long form. Being verbose and self-documenting is better, and the 10 additional characters in this particular instance don't hurt readability a lot. Also the `--` serves an educational purpose, many people ignore this, causing latent bugs. Having it always instead of "when I know about it and feel like it is needed" is better IMHO.
