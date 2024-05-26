From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerotierone: fix static compilation
Date: Sun, 26 May 2024 18:02:07 +0000
Message-ID: <314824.rc1615295390@nixpkgs.nixlore.dev>
In-Reply-To: <314824.rc1615173321@nixpkgs.nixlore.dev>
References: <314824@nixpkgs.nixlore.dev> <314824.rc1615173321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314824#discussion_r1615295390
X-GitHub-Login: wolfgangwalther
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

It's surely only a suggestion, because I tend to find myself asking similar questions, too. My usual approach is to just grep and go with the majority. After all my goal when committing changes is to make them reviewable, too. And being able to say "this is what the majority does" is defensible in a review.

Of course you raised some other points about good / bad patterns in the other thread - and how the majority is sometimes clearly worse. But I guess those are something to solve on a higher level, i.e. discuss a bad pattern in an issue and strive to eliminate the bad pattern all across nixpkgs.
