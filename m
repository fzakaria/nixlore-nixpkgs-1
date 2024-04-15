From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: fix build on darwin (WIP)
Date: Mon, 15 Apr 2024 20:54:05 +0000
Message-ID: <304369.patch.7a8e2c979846@nixpkgs.nixlore.dev>
In-Reply-To: <304369@nixpkgs.nixlore.dev>
References: <304369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304369/commits/7a8e2c979846c14132a514a213b3b80b13986a82
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/0.10.nix    |  1 +
 pkgs/development/compilers/zig/0.11.nix    |  6 +++++
 pkgs/development/compilers/zig/0.9.nix     |  1 +
 pkgs/development/compilers/zig/generic.nix | 29 ++++++++++++++++++++--
 pkgs/top-level/all-packages.nix            |  6 +++++
 5 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
index d02b9ff1c976..b72a6ef7214c 100644
--- a/pkgs/development/compilers/zig/0.10.nix
+++ b/pkgs/development/compilers/zig/0.10.nix
@@ -4,6 +4,7 @@
 , cmake
 , llvmPackages
 , libxml2
+, xcbuild
 , zlib
 , coreutils
 , callPackage
diff --git a/pkgs/development/compilers/zig/0.11.nix b/pkgs/development/compilers/zig/0.11.nix
index b393f42c6513..89bca0b5885f 100644
--- a/pkgs/development/compilers/zig/0.11.nix
+++ b/pkgs/development/compilers/zig/0.11.nix
@@ -3,7 +3,13 @@
 , fetchFromGitHub
 , cmake
 , llvmPackages
+, libcxx
+, CoreServices
+, CoreFoundation
+, Foundation
+, Libsystem
 , libxml2
+, xcbuild
 , zlib
 , coreutils
 , callPackage
diff --git a/pkgs/development/compilers/zig/0.9.nix b/pkgs/development/compilers/zig/0.9.nix
index d648c9c2eb64..d56ba42d6d64 100644
--- a/pkgs/development/compilers/zig/0.9.nix
+++ b/pkgs/development/compilers/zig/0.9.nix
@@ -4,6 +4,7 @@
 , cmake
 , llvmPackages
 , libxml2
+, xcbuild
 , zlib
 , coreutils
 , callPackage
diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 220f3240f285..53ad19b95365 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -3,7 +3,13 @@
 , fetchFromGitHub
 , cmake
 , llvmPackages
+, libcxx
+, CoreServices
+, CoreFoundation
+, Foundation
+, Libsystem
 , libxml2
+, xcbuild
 , zlib
 , coreutils
 , callPackage
@@ -25,7 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     llvmPackages.llvm.dev
-  ];
+  ] ++ (lib.optionals stdenv.isDarwin [
+    xcbuild
+  ]);
 
   buildInputs = [
     libxml2
@@ -34,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     libclang
     lld
     llvm
+  ]) ++ (lib.optionals stdenv.isDarwin [
+    Libsystem
+    CoreServices
+    CoreFoundation
+    Foundation
   ]);
 
   env.ZIG_GLOBAL_CACHE_DIR = "$TMPDIR/zig-cache";
@@ -43,7 +56,19 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace lib/std/zig/system/NativeTargetInfo.zig \
       --replace "/usr/bin/env" "${coreutils}/bin/env"
-  '';
+  ''
+  + (lib.optionalString stdenv.isDarwin ''
+    # To detect the SDK on Darwin, zig's build runs xcrun and xcode-select from /usr/bin instead of PATH
+    substituteInPlace lib/std/zig/system/darwin.zig \
+      --replace-fail "/usr/bin" "${xcbuild}/bin"
+
+    # C++ headers have to be included BEFORE the c standard library headers
+    export NIX_CFLAGS_COMPILE="-isystem ${lib.getDev llvmPackages.libcxx}/include/c++/v1 $NIX_CFLAGS_COMPILE"
+
+    # Framework search paths are missing by default, causing linker errors
+    # TODO: This doesn't actually fix them
+    export NIX_LDFLAGS+=" -F${CoreFoundation}/Library/Frameworks -F${CoreServices}/Library/Frameworks -F${Foundation}/Library/Frameworks"
+  '');
 
   doInstallCheck = true;
   installCheckPhase = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc561f15417a..b6d023516789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25261,6 +25261,12 @@ with pkgs;
   # requires a newer Apple SDK
   zig_0_11 = darwin.apple_sdk_11_0.callPackage ../development/compilers/zig/0.11.nix {
     llvmPackages = llvmPackages_16;
+    inherit (darwin.apple_sdk_11_0) Libsystem;
+    inherit (darwin.apple_sdk_11_0.frameworks)
+      Foundation
+      CoreServices
+      CoreFoundation
+    ;
   };
   zig = zig_0_11;
 
