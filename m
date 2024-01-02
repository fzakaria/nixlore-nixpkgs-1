From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten_3_1_49: init at 3.1.49
Date: Tue, 02 Jan 2024 15:06:06 +0000
Message-ID: <278294.patch.e5c487f69309@nixpkgs.nixlore.dev>
In-Reply-To: <278294@nixpkgs.nixlore.dev>
References: <278294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278294/commits/e5c487f6930985b33f762842268d5633c4a08ee3
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...e-clang-sysroot-include-logic-3.1.49.patch |  42 ++++++
 .../compilers/emscripten/3.1.49.nix           | 141 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +
 3 files changed, 187 insertions(+)
 create mode 100644 pkgs/development/compilers/emscripten/0001-emulate-clang-sysroot-include-logic-3.1.49.patch
 create mode 100644 pkgs/development/compilers/emscripten/3.1.49.nix

diff --git a/pkgs/development/compilers/emscripten/0001-emulate-clang-sysroot-include-logic-3.1.49.patch b/pkgs/development/compilers/emscripten/0001-emulate-clang-sysroot-include-logic-3.1.49.patch
new file mode 100644
index 000000000000..6a57e423bd72
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/0001-emulate-clang-sysroot-include-logic-3.1.49.patch
@@ -0,0 +1,42 @@
+From 4bbbb640934aa653bcfec0335798b77a8935b815 Mon Sep 17 00:00:00 2001
+From: Yureka <yuka@yuka.dev>
+Date: Sat, 7 Aug 2021 09:16:46 +0200
+Subject: [PATCH] emulate clang 'sysroot + /include' logic
+
+Authored-By: Alexander Khovansky <alex@khovansky.me>
+Co-Authored-By: Yureka <yuka@yuka.dev>
+
+Clang provided by nix patches out logic that appends 'sysroot + /include'
+to the include path as well as automatic inclusion of libcxx includes (/include/c++/v1).
+The patch below adds that logic back by introducing cflags emulating this behavior to emcc
+invocations directly.
+
+Important note: with non-nix clang, sysroot/include dir ends up being the last
+in the include search order, right after the resource root.
+Hence usage of -idirafter. Clang also documents an -isystem-after flag
+but it doesn't appear to work
+---
+ emcc.py | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/emcc.py b/emcc.py
+index ba8d1b556..7d89644c5 100755
+--- a/emcc.py
++++ b/emcc.py
+@@ -883,7 +883,12 @@ def parse_s_args(args):
+ 
+ 
+ def emsdk_cflags(user_args):
+-  cflags = ['--sysroot=' + cache.get_sysroot(absolute=True)]
++  cflags = [
++    '--sysroot=' + cache.get_sysroot(absolute=True),
++    '-resource-dir=@resourceDir@',
++    '-idirafter' + cache.get_sysroot(absolute=True) + os.path.join('/include'),
++    '-iwithsysroot' + os.path.join('/include','c++','v1')
++  ]
+ 
+   def array_contains_any_of(hay, needles):
+     for n in needles:
+-- 
+2.40.0
+
diff --git a/pkgs/development/compilers/emscripten/3.1.49.nix b/pkgs/development/compilers/emscripten/3.1.49.nix
new file mode 100644
index 000000000000..83a8232e734a
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/3.1.49.nix
@@ -0,0 +1,141 @@
+{ lib, stdenv, fetchFromGitHub, python3, nodejs, closurecompiler
+, jre, binaryen
+, llvmPackages
+, symlinkJoin, makeWrapper, substituteAll
+, buildNpmPackage
+, emscripten
+}:
+
+stdenv.mkDerivation rec {
+  pname = "emscripten";
+  version = "3.1.49";
+
+  llvmEnv = symlinkJoin {
+    name = "emscripten-llvm-${version}";
+    paths = with llvmPackages; [ clang-unwrapped clang-unwrapped.lib lld llvm ];
+  };
+
+  nodeModules = buildNpmPackage {
+    name = "emscripten-node-modules-${version}";
+    inherit pname version src;
+
+    npmDepsHash = "sha256-Qft+//za5ed6Oquxtcdpv7g5oOc2WmWuRJ/CDe+FEiI=";
+
+    dontBuild = true;
+
+    # Copy node_modules directly.
+    installPhase = ''
+      cp -r node_modules $out/
+    '';
+  };
+
+  src = fetchFromGitHub {
+    owner = "emscripten-core";
+    repo = "emscripten";
+    hash = "sha256-gXZEOE/mpRZSrCIzBQFjtXxvF3IrKXezXJ47rfK5j7E=";
+    rev = version;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ nodejs python3 ];
+
+  patches = [
+    (substituteAll {
+      src = ./0001-emulate-clang-sysroot-include-logic-3.1.49.patch;
+      resourceDir = "${llvmEnv}/lib/clang/16/";
+    })
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    patchShebangs .
+
+    # fixes cmake support
+    sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" emcc.py
+
+    sed -i "/^def check_sanity/a\\  return" tools/shared.py
+
+    echo "EMSCRIPTEN_ROOT = '$out/share/emscripten'" > .emscripten
+    echo "LLVM_ROOT = '${llvmEnv}/bin'" >> .emscripten
+    echo "NODE_JS = '${nodejs}/bin/node'" >> .emscripten
+    echo "JS_ENGINES = [NODE_JS]" >> .emscripten
+    echo "CLOSURE_COMPILER = ['${closurecompiler}/bin/closure-compiler']" >> .emscripten
+    echo "JAVA = '${jre}/bin/java'" >> .emscripten
+    # to make the test(s) below work
+    # echo "SPIDERMONKEY_ENGINE = []" >> .emscripten
+    echo "BINARYEN_ROOT = '${binaryen}'" >> .emscripten
+
+    # make emconfigure/emcmake use the correct (wrapped) binaries
+    sed -i "s|^EMCC =.*|EMCC='$out/bin/emcc'|" tools/shared.py
+    sed -i "s|^EMXX =.*|EMXX='$out/bin/em++'|" tools/shared.py
+    sed -i "s|^EMAR =.*|EMAR='$out/bin/emar'|" tools/shared.py
+    sed -i "s|^EMRANLIB =.*|EMRANLIB='$out/bin/emranlib'|" tools/shared.py
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    appdir=$out/share/emscripten
+    mkdir -p $appdir
+    cp -r . $appdir
+    chmod -R +w $appdir
+
+    mkdir -p $appdir/node_modules
+    cp -r ${nodeModules}/* $appdir/node_modules
+
+    mkdir -p $out/bin
+    for b in em++ em-config emar embuilder.py emcc emcmake emconfigure emmake emranlib emrun emscons emsize; do
+      makeWrapper $appdir/$b $out/bin/$b \
+        --set NODE_PATH ${nodeModules} \
+        --set EM_EXCLUSIVE_CACHE_ACCESS 1 \
+        --set PYTHON ${python3}/bin/python
+    done
+
+    # precompile libc (etc.) in all variants:
+    pushd $TMPDIR
+    echo 'int __main_argc_argv( int a, int b ) { return 42; }' >test.c
+    for LTO in -flto ""; do
+      for BIND in "" "--bind"; do
+        # starting with emscripten 3.1.32+,
+        # if pthreads and relocatable are both used,
+        # _emscripten_thread_exit_joinable must be exported
+        # (see https://github.com/emscripten-core/emscripten/pull/18376)
+        # TODO: get library cache to build with both enabled and function exported
+        $out/bin/emcc $LTO $BIND test.c
+        $out/bin/emcc $LTO $BIND -s RELOCATABLE test.c
+        # starting with emscripten 3.1.48+,
+        # to use pthreads, _emscripten_check_mailbox must be exported
+        # (see https://github.com/emscripten-core/emscripten/pull/20604)
+        # TODO: get library cache to build with pthreads at all
+        # $out/bin/emcc $LTO $BIND -s USE_PTHREADS test.c
+      done
+    done
+    popd
+
+    export PYTHON=${python3}/bin/python
+    export NODE_PATH=${nodeModules}
+    pushd $appdir
+    python test/runner.py test_hello_world
+    popd
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    # HACK: Make emscripten look more like a cc-wrapper to GHC
+    # when building the javascript backend.
+    targetPrefix = "em";
+    bintools = emscripten;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/emscripten-core/emscripten";
+    description = "An LLVM-to-JavaScript Compiler";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ raitobezarius willcohen ];
+    license = licenses.ncsa;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26f01082edd5..db3654ba1f95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7946,6 +7946,10 @@ with pkgs;
     llvmPackages = llvmPackages_17;
   };
 
+  emscripten_3_1_49 = callPackage ../development/compilers/emscripten/3.1.49.nix {
+    llvmPackages = llvmPackages_16;
+  };
+
   emscriptenPackages = recurseIntoAttrs (callPackage ./emscripten-packages.nix { });
 
   emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
