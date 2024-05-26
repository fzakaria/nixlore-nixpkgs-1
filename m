From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix static compilation
Date: Sun, 26 May 2024 17:56:42 +0000
Message-ID: <314824.rc1615292324@nixpkgs.nixlore.dev>
In-Reply-To: <314824.rc1615173321@nixpkgs.nixlore.dev>
References: <314824@nixpkgs.nixlore.dev> <314824.rc1615173321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314824#discussion_r1615292324
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -65,6 +65,19 @@ in stdenv.mkDerivation {
> [...]
> +  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTarget;
> +
> +  # Cargo won't compile to target/release but to target/<RUST_TARGET>/release when a target is
> +  # explicitly defined. The build-system however expects target/release. Hence we just symlink from
> +  # the latter to the former.
> +  preBuild = ''
> +    mkdir --parent -- rustybits/target/release
> +    ln --relative --symbolic -- \

As far as I'm concerned, we have mutual understanding. If there is a strong pressure to go for the shortened flags, I will comply. If this is mere a suggestion from your side, I acknowledge and respectfully defy it 😄
