From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zig: fix darwin SDK lookup
Date: Fri, 24 Jan 2025 15:46:06 +0000
Message-ID: <376427.patch.0ae3ecb356de@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427/commits/0ae3ecb356dec276e1cfb3d445b5c0dde54d5757
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 47 +++++++++++++++-------
 pkgs/development/compilers/zig/hook.nix    |  8 +++-
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 9042271fddd1..159ca35a813a 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   llvmPackages,
+  xcbuild,
   targetPackages,
   libxml2,
   zlib,
@@ -30,10 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = args.patches or [ ];
 
-  nativeBuildInputs = [
-    cmake
-    (lib.getDev llvmPackages.llvm.dev)
-  ];
+  nativeBuildInputs =
+    [
+      cmake
+      (lib.getDev llvmPackages.llvm.dev)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # provides xcode-select, which is required for SDK detection
+      xcbuild
+    ];
 
   buildInputs =
     [
@@ -81,16 +87,29 @@ stdenv.mkDerivation (finalAttrs: {
   # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
   # work in Nix's sandbox. Use env from our coreutils instead.
   postPatch =
-    if lib.versionAtLeast finalAttrs.version "0.12" then
-      ''
-        substituteInPlace lib/std/zig/system.zig \
-          --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
-      ''
-    else
-      ''
-        substituteInPlace lib/std/zig/system/NativeTargetInfo.zig \
-          --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
-      '';
+    (
+      if lib.versionAtLeast finalAttrs.version "0.12" then
+        ''
+          substituteInPlace lib/std/zig/system.zig \
+            --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
+        ''
+      else
+        ''
+          substituteInPlace lib/std/zig/system/NativeTargetInfo.zig \
+            --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
+        ''
+    )
+    # Zig tries to access xcrun and xcode-select at the absolute system path to query the macOS SDK
+    # location, which does not work in the darwin sandbox.
+    # Upstream issue: https://github.com/ziglang/zig/issues/22600
+    # Note that while this fix is already merged upstream and will be included in 0.14+,
+    # we can't fetchpatch the upstream commit as it won't cleanly apply on older versions,
+    # so we substitute the paths instead.
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder finalAttrs.version "0.14") ''
+      substituteInPlace lib/std/zig/system/darwin.zig \
+        --replace-fail /usr/bin/xcrun xcrun \
+        --replace-fail /usr/bin/xcode-select xcode-select
+    '';
 
   postBuild =
     if lib.versionAtLeast finalAttrs.version "0.13" then
diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
index 99adbdeb2b7b..0eba0d5bed12 100644
--- a/pkgs/development/compilers/zig/hook.nix
+++ b/pkgs/development/compilers/zig/hook.nix
@@ -2,12 +2,18 @@
   lib,
   makeSetupHook,
   zig,
+  stdenv,
+  xcbuild,
 }:
 
 makeSetupHook {
   name = "zig-hook";
 
-  propagatedBuildInputs = [ zig ];
+  propagatedBuildInputs =
+    [ zig ]
+    # while xcrun is already included in the darwin stdenv, Zig also needs
+    # xcode-select (provided by xcbuild) for SDK detection
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
 
   substitutions = {
     # This zig_default_flags below is meant to avoid CPU feature impurity in
