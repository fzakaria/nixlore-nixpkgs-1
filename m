From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Fri, 11 Apr 2025 06:48:27 +0000
Message-ID: <396553.rc2038905737@nixpkgs.nixlore.dev>
In-Reply-To: <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev> <396553.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#discussion_r2038905737
X-GitHub-Login: FliegendeWurst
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

```suggestion
        --replace-fail "\''${CMAKE_CXX_COMPILER}" "${gcc}/bin/${stdenv.cc.targetPrefix}gcc"
```
At least this is needed to fix cross-compilation.
