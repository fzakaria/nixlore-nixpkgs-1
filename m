From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] retroarch: add withCores helper
Date: Sat, 23 Nov 2024 11:44:55 +0000
Message-ID: <358405.patch.3aa0725cb357@nixpkgs.nixlore.dev>
In-Reply-To: <358405@nixpkgs.nixlore.dev>
References: <358405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358405/commits/3aa0725cb3576f6ef4b53fe79f7769e50a331aa7
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retroarch-bare/package.nix |  2 ++
 pkgs/by-name/re/retroarch-bare/wrapper.nix |  2 ++
 pkgs/top-level/all-packages.nix            | 18 +++++++++---------
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 96696f8659d8..d83e4b226258 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -37,6 +37,7 @@
   wayland-scanner,
   zlib,
   # wrapper deps
+  libretro,
   libretro-core-info,
   retroarch-assets,
   retroarch-bare,
@@ -153,6 +154,7 @@ stdenv.mkDerivation rec {
       import ./wrapper.nix {
         inherit
           lib
+          libretro
           makeWrapper
           retroarch-bare
           runCommand
diff --git a/pkgs/by-name/re/retroarch-bare/wrapper.nix b/pkgs/by-name/re/retroarch-bare/wrapper.nix
index bdfaabcfbfc8..b3955892d10f 100644
--- a/pkgs/by-name/re/retroarch-bare/wrapper.nix
+++ b/pkgs/by-name/re/retroarch-bare/wrapper.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  libretro,
   makeWrapper,
   retroarch-bare,
   runCommand,
@@ -45,6 +46,7 @@ symlinkJoin {
   passthru = {
     inherit cores;
     unwrapped = retroarch-bare;
+    withCores = coreFun: retroarch-bare.wrapper { cores = (coreFun libretro); };
   };
 
   postBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7235f3752c4..598ca8d95cd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1454,18 +1454,18 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
-  retroarch-full = wrapRetroArch {
-    cores = builtins.filter
-      # Remove cores not supported on platform
-      (c: c ? libretroCore && (lib.meta.availableOn stdenv.hostPlatform c))
-      (builtins.attrValues libretro);
-  };
+  libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
 
-  wrapRetroArch = retroarch-bare.wrapper;
+  retroarch = retroarch-bare.wrapper { };
 
-  retroarch = retroarch-bare.wrapper;
+  retroarch-full = retroarch.withCores (
+    cores:
+      builtins.filter
+        (c: (c ? libretroCore) && (lib.meta.availableOn stdenv.hostPlatform c))
+        (builtins.attrValues cores)
+  );
 
-  libretro = recurseIntoAttrs (callPackage ../applications/emulators/retroarch/cores.nix { });
+  wrapRetroArch = retroarch-bare.wrapper;
 
   # Aliases kept here because they are easier to use
   x16-emulator = x16.emulator;
