From: "chikoyeat" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] patch new
Date: Wed, 15 Jan 2025 09:25:29 +0000
Message-ID: <373998.patch.9d46e5e055c8@nixpkgs.nixlore.dev>
In-Reply-To: <373998@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998/commits/9d46e5e055c81748c1f3c56d3a251388aaba7610
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/extempore/default.nix           | 98 ++-----------------
 .../extempore/llvm-3.8.0-extempore.patch      | 48 +++++++++
 2 files changed, 58 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch

diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
index cfbf84b5fc6c..802ac852e264 100644
--- a/pkgs/development/compilers/extempore/default.nix
+++ b/pkgs/development/compilers/extempore/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
-  writeText,
   cmake,
   pkg-config,
   pcre,
@@ -14,61 +13,11 @@
   python3,
   libffi,
   xorg,
-  mesa, # Mesa for OpenGL support
-  libGL, # Added explicit libGL dependency
+  mesa,
+  libGL,
 }:
-let
-  llvm-patch = writeText "llvm-3.8.0-extempore.patch" ''
-    --- lib/AsmParser/LLParser.cpp	2015-12-21 09:07:14.000000000 -0500
-    +++ lib/AsmParser/LLParser.cpp	2016-04-11 13:38:21.988165739 -0400
-    @@ -1835,8 +1835,14 @@
-         // If the type hasn't been defined yet, create a forward definition and
-         // remember where that forward def'n was seen (in case it never is defined).
-         if (!Entry.first) {
-    -      Entry.first = StructType::create(Context, Lex.getStrVal());
-    -      Entry.second = Lex.getLoc();
-    +      // this here for extempore
-    +      if (M->getTypeByName(Lex.getStrVal())) {
-    +        Entry.first = M->getTypeByName(Lex.getStrVal());
-    +        Entry.second = SMLoc();
-    +      } else {
-    +        Entry.first = StructType::create(Context, Lex.getStrVal());
-    +        Entry.second = Lex.getLoc();
-    +      }
-         }
-         Result = Entry.first;
-         Lex.Lex();
-    --- lib/ExecutionEngine/MCJIT/MCJIT.cpp	2015-11-05 14:24:56.000000000 -0500
-    +++ lib/ExecutionEngine/MCJIT/MCJIT.cpp	2016-04-11 13:39:15.556164550 -0400
-    @@ -529,6 +529,15 @@
-             rv.IntVal = APInt(32, PF(ArgValues[0].IntVal.getZExtValue()));
-             return rv;
-           }
-    +      if (FTy->getNumParams() == 1 &&
-    +          RetTy->isVoidTy() &&
-    +          FTy->getParamType(0)->isPointerTy()) {
-    +        GenericValue rv;
-    +        void (*PF)(char *) = (void(*)(char *))FPtr;
-    +        char* mzone = (char*) GVTOP(ArgValues[0]);
-    +        PF(mzone);
-    +        return rv;
-    +      }
-           break;
-         }
-       }
-    --- include/llvm/IR/ValueMap.h	2015-08-04 00:30:24.000000000 +0200
-    +++ include/llvm/IR/ValueMap.h	2018-07-14 21:09:09.769502736 +0200
-    @@ -99,7 +99,7 @@
-       explicit ValueMap(const ExtraData &Data, unsigned NumInitBuckets = 64)
-           : Map(NumInitBuckets), Data(Data) {}
-
-    -  bool hasMD() const { return MDMap; }
-    +  bool hasMD() const { return static_cast<bool>(MDMap); }
-       MDMapT &MD() {
-         if (!MDMap)
-           MDMap.reset(new MDMapT);
-  '';
 
+let
   llvm-patched = stdenv.mkDerivation {
     pname = "llvm";
     version = "3.8.0";
@@ -78,7 +27,7 @@ let
       hash = "sha256-VVsCjp7g9kRf+PlJ6hDpzYvg0ISEDiH7vh0x1R/AbkY=";
     };
 
-    patches = [ llvm-patch ];
+    patches = [ ./llvm-3.8.0-extempore.patch ];
     patchFlags = [ "-p0" ];
 
     nativeBuildInputs = [
@@ -101,32 +50,6 @@ let
       "-DLLVM_TARGETS_TO_BUILD=X86"
     ];
 
-    configurePhase = ''
-      runHook preConfigure
-      mkdir -p build
-      cd build
-      cmake $cmakeFlags $PWD/.. -DCMAKE_INSTALL_PREFIX=$out
-      runHook postConfigure
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-      make -j$NIX_BUILD_CORES
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      make install
-      mkdir -p $out/src
-      cd ..
-      cp -r . $out/src/
-      cd $out
-      tar -czf $out/llvm-3.8.0.src-patched-for-extempore.tar.xz src/*
-      rm -rf $out/src
-      runHook postInstall
-    '';
-
     enableParallelBuilding = true;
   };
 
@@ -156,7 +79,7 @@ stdenv.mkDerivation rec {
     boost
     zlib
     mesa
-    libGL # Added explicit libGL dependency
+    libGL
     xorg.libX11
     xorg.libXext
     xorg.libXrandr
@@ -173,20 +96,19 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DLLVM_DIR=${llvm-patched}"
     "-DEXT_TERM_SUPPORT=ON"
-    "-DCMAKE_INSTALL_PREFIX=$out"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
   ];
 
-  # Added NIX_CFLAGS_COMPILE to include OpenGL headers
   NIX_CFLAGS_COMPILE = "-I${libGL.dev}/include";
 
   enableParallelBuilding = true;
 
-  meta = {
+  meta = with lib; {
     description = "A cyber-physical programming environment for live coding";
     homepage = "https://extemporelang.github.io/";
-    license = lib.licenses.bsd2;
-    maintainers = [ lib.maintainers.qxrein ];
-    platforms = lib.platforms.unix;
+    license = licenses.bsd2;
+    maintainers = [ maintainers.qxrein ];
+    platforms = platforms.unix;
     mainProgram = "extempore";
   };
 }
diff --git a/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch b/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch
new file mode 100644
index 000000000000..f3540c020f0e
--- /dev/null
+++ b/pkgs/development/compilers/extempore/llvm-3.8.0-extempore.patch
@@ -0,0 +1,48 @@
+--- lib/AsmParser/LLParser.cpp	2015-12-21 09:07:14.000000000 -0500
++++ lib/AsmParser/LLParser.cpp	2016-04-11 13:38:21.988165739 -0400
+@@ -1835,8 +1835,14 @@
+     // If the type hasn't been defined yet, create a forward definition and
+     // remember where that forward def'n was seen (in case it never is defined).
+     if (!Entry.first) {
+-      Entry.first = StructType::create(Context, Lex.getStrVal());
+-      Entry.second = Lex.getLoc();
++      // this here for extempore
++      if (M->getTypeByName(Lex.getStrVal())) {
++        Entry.first = M->getTypeByName(Lex.getStrVal());
++        Entry.second = SMLoc();
++      } else {
++        Entry.first = StructType::create(Context, Lex.getStrVal());
++        Entry.second = Lex.getLoc();
++      }
+     }
+     Result = Entry.first;
+     Lex.Lex();
+--- lib/ExecutionEngine/MCJIT/MCJIT.cpp	2015-11-05 14:24:56.000000000 -0500
++++ lib/ExecutionEngine/MCJIT/MCJIT.cpp	2016-04-11 13:39:15.556164550 -0400
+@@ -529,6 +529,15 @@
+         rv.IntVal = APInt(32, PF(ArgValues[0].IntVal.getZExtValue()));
+         return rv;
+       }
++      if (FTy->getNumParams() == 1 &&
++          RetTy->isVoidTy() &&
++          FTy->getParamType(0)->isPointerTy()) {
++        GenericValue rv;
++        void (*PF)(char *) = (void(*)(char *))FPtr;
++        char* mzone = (char*) GVTOP(ArgValues[0]);
++        PF(mzone);
++        return rv;
++      }
+       break;
+     }
+   }
+--- include/llvm/IR/ValueMap.h	2015-08-04 00:30:24.000000000 +0200
++++ include/llvm/IR/ValueMap.h	2018-07-14 21:09:09.769502736 +0200
+@@ -99,7 +99,7 @@
+   explicit ValueMap(const ExtraData &Data, unsigned NumInitBuckets = 64)
+       : Map(NumInitBuckets), Data(Data) {}
+
+-  bool hasMD() const { return MDMap; }
++  bool hasMD() const { return static_cast<bool>(MDMap); }
+   MDMapT &MD() {
+     if (!MDMap)
+       MDMap.reset(new MDMapT);
