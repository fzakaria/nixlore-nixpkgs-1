From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] magma: fix test libs with static builds; fix 2.6.x build error
Date: Sat, 16 Mar 2024 00:28:08 +0000
Message-ID: <296249.rc1526994528@nixpkgs.nixlore.dev>
In-Reply-To: <296249.rc1526987679@nixpkgs.nixlore.dev>
References: <296249@nixpkgs.nixlore.dev> <296249.rc1526987679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296249#discussion_r1526994528
X-GitHub-Login: SomeoneSerge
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

Iirc yes. It also might be that upstream considers these tests "private" and doesn't provide a way to install them on purpose
