From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Mon, 07 Apr 2025 10:17:58 +0000
Message-ID: <396553.rc2030934817@nixpkgs.nixlore.dev>
In-Reply-To: <396553.rc2030502950@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev> <396553.rc2030502950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#discussion_r2030934817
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

That causes a build failure because this unfortunately only works with GCC (whereas `stdenv` uses Clang here):
```
$ nix run nixpkgs#gcc -- --print-file-name=libstdc++.a
/nix/store/2agih0y5ns3sgbviw2xhivdgg59b41g9-gcc-14-20241116/lib/gcc/x86_64-unknown-linux-gnu/14.2.1/../../../libstdc++.a
$ nix run nixpkgs#clang -- --print-file-name=libstdc++.a
libstdc++.a # Then: file not found
```
That's the reason this substitute was added. It uses Clang without this susbstitute and in a previous nixpkgs version, that would return the same path as GCC does nowadays (which isn't shipped with Clang but with GCC, so that was a "leak" and was fixed).
