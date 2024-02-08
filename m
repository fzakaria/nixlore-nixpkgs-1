From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] magma: general fixups
Date: Thu, 08 Feb 2024 15:06:40 +0000
Message-ID: <283777.rc1483129366@nixpkgs.nixlore.dev>
In-Reply-To: <283777.rc1481889010@nixpkgs.nixlore.dev>
References: <283777@nixpkgs.nixlore.dev> <283777.rc1481889010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283777#discussion_r1483129366
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -129,30 +145,53 @@ stdenv.mkDerivation {
> [...]
> +    # NOTE: Magma doesn't provide tests for sparse solvers for ROCm, but it does for CUDA -- we put them both in the same
> +    # install command to avoid the case where a glob would fail to find any files and cause the install command to fail
> +    # because it has no files to install.
> +    + ''
> +      install -Dm755 ./testing/testing_* ./sparse/testing/testing_* -t "$test/bin/"
> +      install -Dm755 ./lib/libtester.so ./lib/liblapacktest.so -t "$test/lib/"
> +    ''
> +    # All of the test executables and libraries will have a reference to the build directory in their RPATH, which we

Well, I'd generally say it is because this is a fairly backwards solution and makes the dependencies between phases more critical, et cetera, et cetera. You are, however, boiling in this pot pretty much non-stop so it's probably not long before the whole thing is revamped again, and then why not let this slip 😆
