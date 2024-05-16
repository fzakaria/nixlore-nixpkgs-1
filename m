From: "tracteurblinde" <tracteurblinde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_emscripten_3.1.51_=E2=86=92_3.1.57?=
Date: Thu, 16 May 2024 19:19:44 +0000
Message-ID: <306649.c2116016455@nixpkgs.nixlore.dev>
In-Reply-To: <306649@nixpkgs.nixlore.dev>
References: <306649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306649#issuecomment-2116016455
X-GitHub-Login: tracteurblinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: 3.1.57 is not currently compatible with the version of llvm in tree (18.1.5). The latest compatible version with llvm 18.1.5 appears to be Emscripten 3.1.54.

The emscripten nixpkg (3.1.51) currently uses an LLVM17 environment which needs be migrated to LLVM18. The configuration as it exists today doesn't work in some cases. (Godot4.3dev6 web template builds failed missing `--keep-section=target_features` in `wasm-ld`, prompting finding this issue)

Emscripten 3.1.51 seems to be compatible with the LLVM 18.1.5 currently in nixpkgs unstable. Emscripten 3.1.59 (current as of this comment) and 3.1.57 are not compatible with that version of LLVM (In my usage, ran into errors with `--no-growable-memory` and `--initial-memory`).

These flags were introduced in Emscripten 3.1.55 making the last compatible version against the current in-tree dependencies 3.1.54.

This override was able to successfully build the godot4.3dev6 web templates using Emscripten 3.1.54
```nix
# nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable/3281bec7174f679eabf584591e75979a258d8c40";
  emscripten = pkgs.emscripten.overrideAttrs (old: rec {
    version = "3.1.54";
    src = fetchFromGitHub {
      owner = "emscripten-core";
      repo = "emscripten";
      rev = version;
      sha256 = "IY57pFgNGxC2tpzlEhn/ZFZgmL4spCJ1ZnXQID9lrT8=";
    };
    llvmEnv = pkgs.symlinkJoin {
      name = "emscripten-llvm-${version}";
      paths = with pkgs.llvmPackages_18; [ clang-unwrapped clang-unwrapped.lib lld llvm ];
    };
    patches = [
      (pkgs.substituteAll {
        src = "${nixpkgs}/pkgs/development/compilers/emscripten/0001-emulate-clang-sysroot-include-logic.patch";
        resourceDir = "${llvmEnv}/lib/clang/18/";
      })
    ];
    buildPhase = ''
      runHook preBuild

      patchShebangs .

      # emscripten 3.1.54 requires LLVM tip-of-tree instead of LLVM 18
      sed -i -e "s/EXPECTED_LLVM_VERSION = 19/EXPECTED_LLVM_VERSION = 18.1/g" tools/shared.py

      # fixes cmake support
      sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" emcc.py

      sed -i "/^def check_sanity/a\\  return" tools/shared.py

      echo "EMSCRIPTEN_ROOT = '$out/share/emscripten'" > .emscripten
      echo "LLVM_ROOT = '${llvmEnv}/bin'" >> .emscripten
      echo "NODE_JS = '${pkgs.nodejs_18}/bin/node'" >> .emscripten
      echo "JS_ENGINES = [NODE_JS]" >> .emscripten
      echo "CLOSURE_COMPILER = ['${pkgs.closurecompiler}/bin/closure-compiler']" >> .emscripten
      echo "JAVA = '${pkgs.jre}/bin/java'" >> .emscripten
      # to make the test(s) below work
      # echo "SPIDERMONKEY_ENGINE = []" >> .emscripten
      echo "BINARYEN_ROOT = '${pkgs.binaryen}'" >> .emscripten

      # make emconfigure/emcmake use the correct (wrapped) binaries
      sed -i "s|^EMCC =.*|EMCC='$out/bin/emcc'|" tools/shared.py
      sed -i "s|^EMXX =.*|EMXX='$out/bin/em++'|" tools/shared.py
      sed -i "s|^EMAR =.*|EMAR='$out/bin/emar'|" tools/shared.py
      sed -i "s|^EMRANLIB =.*|EMRANLIB='$out/bin/emranlib'|" tools/shared.py

      runHook postBuild
    '';
  });
```
