From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/systems: Add gnux32, muslx32, isX32
Date: Tue, 15 Apr 2025 08:40:31 +0000
Message-ID: <398802.patch.489024db2240@nixpkgs.nixlore.dev>
In-Reply-To: <398802@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802/commits/489024db2240ab826cfd27e3c200a7ac592aec47
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add parsing support for gnux32 and musl32, basic information, and a
predicate isX32.

X32 is an ILP32 ABI for x86_64. The glibc and musl are known as gnux32
and muslx32, respectively.
---
 lib/systems/default.nix                         | 8 +++++++-
 lib/systems/doubles.nix                         | 4 ++++
 lib/systems/inspect.nix                         | 7 +++++++
 lib/systems/parse.nix                           | 7 +++++++
 pkgs/build-support/bintools-wrapper/default.nix | 2 ++
 pkgs/top-level/stage.nix                        | 2 ++
 6 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 67bd9826465c..4df42996a8cf 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -96,6 +96,7 @@ let
           canExecute =
             platform:
             final.isAndroid == platform.isAndroid
+            && final.isX32 == platform.isX32 # Not default enabled
             && parse.isCompatible final.parsed.cpu platform.parsed.cpu
             && final.parsed.kernel == platform.parsed.kernel;
           isCompatible =
@@ -162,7 +163,12 @@ let
           # for this platform normally assume.
           libDir =
             if final.isLinux then
-              if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
+              if final.isX32 then
+                "libx32"
+              else if final.isx86_64 || final.isMips64 || final.isPower64 then
+                "lib64"
+              else
+                "lib"
             else
               null;
           extensions =
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index b2a66021dfc9..be94cfe32452 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -180,6 +180,10 @@ in
     ++ filterDoubles (matchAttrs {
       kernel = parse.kernels.linux;
       abi = parse.abis.gnuabielfv2;
+    })
+    ++ filterDoubles (matchAttrs {
+      kernel = parse.kernels.linux;
+      abi = parse.abis.gnux32;
     });
   illumos = filterDoubles predicates.isSunOS;
   linux = filterDoubles predicates.isLinux;
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index c330d5473bc5..da9b3b64d739 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -53,6 +53,11 @@ rec {
         bits = 64;
       };
     };
+    isX32 = {
+      abi = {
+        abi = "x32";
+      };
+    };
     isPower = {
       cpu = {
         family = "power";
@@ -369,6 +374,7 @@ rec {
         gnueabihf
         gnuabielfv1
         gnuabielfv2
+        gnux32
       ];
     isMusl =
       with abis;
@@ -378,6 +384,7 @@ rec {
         musleabihf
         muslabin32
         muslabi64
+        muslx32
       ];
     isUClibc =
       with abis;
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a7f65e69bf4c..6ddd6e71fb4e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -711,6 +711,13 @@ rec {
       abi = "n32";
     };
 
+    gnux32 = {
+      abi = "x32";
+    };
+    muslx32 = {
+      abi = "x32";
+    };
+
     gnuabielfv2 = {
       abi = "elfv2";
     };
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 195a7091242a..d98cb84f8f98 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -141,6 +141,8 @@ let
       "${sharedLibraryLoader}/libexec/ld.elf_so"
     else if targetPlatform.system == "i686-linux" then
       "${sharedLibraryLoader}/lib/ld-linux.so.2"
+    else if targetPlatform.isX32 then
+      "${sharedLibraryLoader}/lib/ld-linux-x32.so.2"
     else if targetPlatform.system == "x86_64-linux" then
       "${sharedLibraryLoader}/lib/ld-linux-x86-64.so.2"
     else if targetPlatform.system == "s390x-linux" then
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 2af30f3de4ec..4fca37148470 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -100,11 +100,13 @@ let
             gnuabi64 = lib.systems.parse.abis.muslabi64;
             gnuabielfv2 = lib.systems.parse.abis.musl;
             gnuabielfv1 = lib.systems.parse.abis.musl;
+            gnux32 = lib.systems.parse.abis.muslx32;
             # The following two entries ensure that this function is idempotent.
             musleabi = lib.systems.parse.abis.musleabi;
             musleabihf = lib.systems.parse.abis.musleabihf;
             muslabin32 = lib.systems.parse.abis.muslabin32;
             muslabi64 = lib.systems.parse.abis.muslabi64;
+            muslx32 = lib.systems.parse.abis.muslx32;
           }
           .${parsed.abi.name} or lib.systems.parse.abis.musl;
       }
