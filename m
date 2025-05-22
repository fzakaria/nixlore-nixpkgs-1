From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Thu, 22 May 2025 18:40:00 +0000
Message-ID: <409851.patch.124de9e4c161@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851/commits/124de9e4c1611b6fb8705c13173c3f32f8e8bfd0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix    | 25 +--------------------
 pkgs/top-level/all-packages.nix  | 38 ++++++++++++++++++++++++++++++++
 pkgs/top-level/release-cross.nix |  2 ++
 3 files changed, 41 insertions(+), 24 deletions(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 69ea14be5c83..940085e80d4c 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -103,30 +103,7 @@ lib.init bootStages
 
             hasCC = !stdenvNoCC.targetPlatform.isGhcjs;
 
-            cc =
-              if crossSystem.useiOSPrebuilt or false then
-                buildPackages.darwin.iosSdkPkgs.clang
-              else if crossSystem.useAndroidPrebuilt or false then
-                buildPackages."androidndkPkgs_${crossSystem.androidNdkVersion}".clang
-              else if
-                targetPlatform.isGhcjs
-              # Need to use `throw` so tryEval for splicing works, ugh.  Using
-              # `null` or skipping the attribute would cause an eval failure
-              # `tryEval` wouldn't catch, wrecking accessing previous stages
-              # when there is a C compiler and everything should be fine.
-              then
-                throw "no C compiler provided for this platform"
-              else if crossSystem.isDarwin then
-                buildPackages.llvmPackages.libcxxClang
-              else if crossSystem.useLLVM or false then
-                buildPackages.llvmPackages.clang
-              else if crossSystem.useZig or false then
-                buildPackages.zig.cc
-              else if crossSystem.useArocc or false then
-                buildPackages.arocc
-              else
-                buildPackages.gcc;
-
+            cc = buildPackages.ccChooser crossSystem buildPackages null;
           };
         in
         if config ? replaceCrossStdenv then
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 899a667a781e..e6076468931e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8197,6 +8197,44 @@ with pkgs;
       null;
 
   # We can choose:
+  ccChooser =
+    platform: pkgs: fallback:
+    let
+      # TODO: use cc when https://github.com/NixOS/nixpkgs/pull/365057 is merged
+      inherit (platform) useLLVM isDarwin isGhcjs;
+      useArocc = platform.useArocc or false;
+      useZig = platform.useZig or false;
+      useiOSPrebuilt = platform.useiOSPrebuilt or false;
+      useAndroidPrebuilt = platform.useAndroidPrebuilt or false;
+    in
+    if useiOSPrebuilt then
+      pkgs.darwin.iosSdkPkgs.clang or fallback
+    else if useAndroidPrebuilt then
+      pkgs."androidndkPkgs_${platform.androidNdkVersion}".clang or fallback
+    else if isGhcjs then
+      # Need to use `throw` so tryEval for splicing works, ugh.  Using
+      # `null` or skipping the attribute would cause an eval failure
+      # `tryEval` wouldn't catch, wrecking accessing previous stages
+      # when there is a C compiler and everything should be fine.
+      # NOTE: maybe we remove this and return null instead?
+      throw "no C compiler provided for this platform"
+    else if isDarwin then
+      pkgs.llvmPackages.libcxxClang or fallback
+    else if useArocc then
+      pkgs.arocc or fallback
+    else if useZig then
+      pkgs.zig.cc or fallback
+    else if useLLVM then
+      pkgs.llvmPackages.clang or fallback
+    else
+      # NOTE: we shouldn't imply GCC, ideally we should either fallback, null, or error.
+      pkgs.gcc or fallback;
+
+  # The default C compiler to use, this has been provided by the stdenv for a long time.
+  # However, we're working to move it out of the stdenv. It is recommended to switch to
+  # this attribute and using an "stdenvNoCC" as soon as possible.
+  cc = ccChooser stdenv.targetPlatform pkgs null;
+
   libc =
     let
       inherit (stdenv.hostPlatform) libc;
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 22cc2ce290e8..679ca56b7fa4 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -72,12 +72,14 @@ let
     buildPackages.binutils = nativePlatforms;
     buildPackages.gcc = nativePlatforms;
     libc = nativePlatforms;
+    cc = nativePlatforms;
   };
 
   common = {
     buildPackages.binutils = nativePlatforms;
     gmp = nativePlatforms;
     libc = nativePlatforms;
+    cc = nativePlatforms;
     nix = nativePlatforms;
     nixVersions.git = nativePlatforms;
     mesa = nativePlatforms;
