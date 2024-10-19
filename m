From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Sat, 19 Oct 2024 19:30:46 +0000
Message-ID: <343743.c2424163602@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2424163602
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also very interested in this, since the emscripten toolchain currently in nixpkgs has a version mismatch between emscripten and binaryen that i'm always running into (see here: https://github.com/emscripten-core/emscripten/issues/22249#issuecomment-2327492966). To be able to work I've locally bumped just binaryen and just disabled the the tests, which allowed me to keep working, but I'm looking forward to this being properly fixed, so I did some digging.

I found the cause of this problem, which is that [here](https://github.com/WebAssembly/binaryen/pull/6853) binaryen added some test files as a git submodule, and since we clone the source without submodules, some parts of the testsuite are missing.

I've changed the configure phase to symlink the testsuite into test/spec/testsuite and got everything working, not sure if there is a more elegant way, it feels a bit clunky. Another way would be to git clone recursively, but that would also pull things like googletest.

With the changed binaryen derivation below I can build binaryen and emscripten without issue on x86_64-linux. I did not yet try to actually use the resulting toolchain.
``` nix
{ lib, stdenv, cmake, python3, fetchFromGitHub, emscripten,
  gtest, lit, nodejs, filecheck
}:
let
  testsuite = fetchFromGitHub {
    owner = "WebAssembly";
    repo = "testsuite";
    rev = "e05365077e13a1d86ffe77acfb1a835b7aa78422";
    hash = "sha256-yvZ5AZTPUA6nsD3xpFC0VLthiu2CxVto66RTXBXXeJM=";
  };
in
  stdenv.mkDerivation rec {
    pname = "binaryen";
    version = "119";

    src = fetchFromGitHub {
      owner = "WebAssembly";
      repo = "binaryen";
      rev = "version_${version}";
      hash = "sha256-JYXtN3CW4qm/nnjGRvv3GxQ0x9O9wHtNYQLqHIYTTOA=";
    };

    nativeBuildInputs = [ cmake python3 ];

    preConfigure = ''
      if [ $doCheck -eq 1 ]; then
        sed -i '/googletest/d' third_party/CMakeLists.txt
        rmdir test/spec/testsuite
        ln -s ${testsuite} test/spec/testsuite
      else
        cmakeFlagsArray=($cmakeFlagsArray -DBUILD_TESTS=0)
      fi
    '';

    nativeCheckInputs = [ gtest lit nodejs filecheck ];
    checkPhase = ''
      LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$PWD/lib python3 ../check.py $tests
    '';

    tests = [
      "version" "wasm-opt" "wasm-dis"
      "crash" "dylink" "ctor-eval"
      "wasm-metadce" "wasm-reduce" "spec"
      "lld" "wasm2js" "validator"
      "example" "unit"
      # "binaryenjs" "binaryenjs_wasm" # not building this
      "lit" "gtest"
    ];
    doCheck = stdenv.isLinux;

    meta = with lib; {
      homepage = "https://github.com/WebAssembly/binaryen";
      description = "Compiler infrastructure and toolchain library for WebAssembly, in C++";
      platforms = platforms.all;
      maintainers = with maintainers; [ asppsa willcohen ];
      license = licenses.asl20;
    };
    passthru.tests = {
      inherit emscripten;
    };
  }
```
