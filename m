From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: fix test libs with static builds; fix 2.6.x build error
Date: Sat, 16 Mar 2024 00:36:39 +0000
Message-ID: <296249.rc1527001442@nixpkgs.nixlore.dev>
In-Reply-To: <296249.rc1526987679@nixpkgs.nixlore.dev>
References: <296249@nixpkgs.nixlore.dev> <296249.rc1526987679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296249#discussion_r1527001442
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -182,7 +190,7 @@ stdenv.mkDerivation {
>      # because it has no files to install.
>      + ''
>        install -Dm755 ./testing/testing_* ./sparse/testing/testing_* -t "$test/bin/"
> -      install -Dm755 ./lib/libtester.so ./lib/liblapacktest.so -t "$test/lib/"
> +      install -Dm755 ./lib/lib*test*.* -t "$test/lib/"

Tracked in #296286
