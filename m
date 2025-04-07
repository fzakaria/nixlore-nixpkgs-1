From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Mon, 07 Apr 2025 15:14:03 +0000
Message-ID: <396553.rc2031471076@nixpkgs.nixlore.dev>
In-Reply-To: <396553.rc2030502950@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev> <396553.rc2030502950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#discussion_r2031471076
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -91,7 +92,12 @@ stdenv.mkDerivation (rec {
> [...]
>          --replace-fail "https://github.com/google/benchmark/archive/v$benchmarkRev.tar.gz" "$NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar" \
> -        --replace-fail "https://github.com/google/googletest/archive/release-$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
> +        --replace-fail "https://github.com/google/googletest/archive/refs/tags/v$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
> +
> +    # The build system will run $CMAKE_CXX_COMPILER --print-file-name=libstdc++.a here, which used
> +    # to work due to GCC parts leaking into Clang. This has been fixed, so we must now use gcc here.
> +    substituteInPlace src/libponyc/CMakeLists.txt \
> +        --replace-fail "\''${CMAKE_CXX_COMPILER}" "${gcc}/bin/gcc"

I don't really understand. Isn't the problem that clang does *not* have libcxx so it just echoes back the file name it doesn't know about? Wouldn't we want clang *with* libcxx?
