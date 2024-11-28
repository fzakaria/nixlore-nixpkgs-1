From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aflplusplus: add a knob for persistent replay support
Date: Thu, 28 Nov 2024 08:57:20 +0000
Message-ID: <359796.patch.19472ad95340@nixpkgs.nixlore.dev>
In-Reply-To: <359796@nixpkgs.nixlore.dev>
References: <359796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359796/commits/19472ad953403b483fdb8b50086011d10fb0cc56
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a trigger for enabling replaying of persistent mode crashes with AFL++. This can be useful if the target is stateful and crashes aren't reproducible on their own. Due to the state-keeping, this comes at a performance cost and thus is disabled by default. To use it, AFL++ needs to be started with the `AFL_PERSISTENT_RECORD` environment variable set to a number [1].

[1]: https://github.com/AFLplusplus/AFLplusplus/blob/3af042d5bf3116a194168f5d1e40311a484959e8/include/config.h#L92-L98
---
 pkgs/tools/security/aflplusplus/default.nix | 61 ++++++++++++---------
 1 file changed, 35 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
index c6ca1a21ef60..9073c59b33f4 100644
--- a/pkgs/tools/security/aflplusplus/default.nix
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -17,6 +17,10 @@
   wine ? null,
   cmocka,
   llvmPackages,
+
+  # Enables support for replaying persistent mode test cases, which is useful
+  # when the target keeps state and crashes aren't reproducible on their own.
+  persistentReplaySupport ? false,
 }:
 
 # wine fuzzing is only known to work for win32 binaries, and using a mixture of
@@ -67,32 +71,37 @@ let
     # warning: "_FORTIFY_SOURCE" redefined
     hardeningDisable = [ "fortify" ];
 
-    postPatch = ''
-      # Don't care about this.
-      rm Android.bp
-
-      # Replace the CLANG_BIN variables with the correct path.
-      # Replace "gcc" and friends with full paths in afl-gcc.
-      # Prevents afl-gcc picking up any (possibly incorrect) gcc from the path.
-      # Replace LLVM_BINDIR with a non-existing path to give a hard error when it's used.
-      substituteInPlace src/afl-cc.c \
-        --replace-fail "CLANGPP_BIN" '"${clang}/bin/clang++"' \
-        --replace-fail "CLANG_BIN" '"${clang}/bin/clang"' \
-        --replace-fail '"gcc"' '"${gcc}/bin/gcc"' \
-        --replace-fail '"g++"' '"${gcc}/bin/g++"' \
-        --replace-fail 'getenv("AFL_PATH")' "(getenv(\"AFL_PATH\") ? getenv(\"AFL_PATH\") : \"$out/lib/afl\")"
-
-      substituteInPlace src/afl-ld-lto.c \
-        --replace-fail 'LLVM_BINDIR' '"/nixpkgs-patched-does-not-exist"'
-
-      # Remove the rest of the line
-      sed -i 's|LLVM_BINDIR = .*|LLVM_BINDIR = |' utils/aflpp_driver/GNUmakefile
-      substituteInPlace utils/aflpp_driver/GNUmakefile \
-        --replace-fail 'LLVM_BINDIR = ' 'LLVM_BINDIR = ${clang}/bin/'
-
-      substituteInPlace GNUmakefile.llvm \
-        --replace-fail "\$(LLVM_BINDIR)/clang" "${clang}/bin/clang"
-    '';
+    postPatch =
+      ''
+        # Don't care about this.
+        rm Android.bp
+
+        # Replace the CLANG_BIN variables with the correct path.
+        # Replace "gcc" and friends with full paths in afl-gcc.
+        # Prevents afl-gcc picking up any (possibly incorrect) gcc from the path.
+        # Replace LLVM_BINDIR with a non-existing path to give a hard error when it's used.
+        substituteInPlace src/afl-cc.c \
+          --replace-fail "CLANGPP_BIN" '"${clang}/bin/clang++"' \
+          --replace-fail "CLANG_BIN" '"${clang}/bin/clang"' \
+          --replace-fail '"gcc"' '"${gcc}/bin/gcc"' \
+          --replace-fail '"g++"' '"${gcc}/bin/g++"' \
+          --replace-fail 'getenv("AFL_PATH")' "(getenv(\"AFL_PATH\") ? getenv(\"AFL_PATH\") : \"$out/lib/afl\")"
+
+        substituteInPlace src/afl-ld-lto.c \
+          --replace-fail 'LLVM_BINDIR' '"/nixpkgs-patched-does-not-exist"'
+
+        # Remove the rest of the line
+        sed -i 's|LLVM_BINDIR = .*|LLVM_BINDIR = |' utils/aflpp_driver/GNUmakefile
+        substituteInPlace utils/aflpp_driver/GNUmakefile \
+          --replace-fail 'LLVM_BINDIR = ' 'LLVM_BINDIR = ${clang}/bin/'
+
+        substituteInPlace GNUmakefile.llvm \
+          --replace-fail "\$(LLVM_BINDIR)/clang" "${clang}/bin/clang"
+      ''
+      + lib.optionalString persistentReplaySupport ''
+        substituteInPlace include/config.h \
+          --replace-fail '// #define AFL_PERSISTENT_RECORD' '#define AFL_PERSISTENT_RECORD'
+      '';
 
     env.NIX_CFLAGS_COMPILE = toString [
       # Needed with GCC 12
