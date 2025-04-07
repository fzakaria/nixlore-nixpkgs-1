From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] treewide: adopt android tools to android team
Date: Mon, 07 Apr 2025 17:40:41 +0000
Message-ID: <396869.patch.956d7f4ed07b@nixpkgs.nixlore.dev>
In-Reply-To: <396869@nixpkgs.nixlore.dev>
References: <396869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396869/commits/956d7f4ed07bc2ee8ac6c72a5c9c4ff982874f2d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio-for-platform/common.nix         | 2 +-
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix       | 7 ++++++-
 pkgs/development/androidndk-pkgs/default.nix               | 2 +-
 pkgs/development/mobile/androidenv/default.nix             | 5 +----
 pkgs/tools/misc/android-tools/default.nix                  | 2 +-
 5 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 791f4c948e7f..ae0ea00f7fb4 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -188,7 +188,7 @@ runCommand drvName
       # binaries are also distributed as proprietary software (unlike the
       # source-code itself).
       platforms = [ "x86_64-linux" ];
-      maintainers = with maintainers; [ robbins ];
+      maintainers = teams.android.members ++ (with maintainers; [ robbins ]);
       mainProgram = pname;
     };
   }
diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index ee9c6857afc3..02501154b8fb 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -74,7 +74,7 @@ let
   );
 in
 
-rec {
+lib.recurseIntoAttrs rec {
   # Misc tools
   binaries = stdenv.mkDerivation {
     pname = "${targetPrefix}ndk-toolchain";
@@ -138,6 +138,11 @@ rec {
 
       patchShebangs $out/bin
     '';
+    meta = {
+      description = "The Android NDK toolchain, tuned for other platforms";
+      license = with lib.licenses; [ unfree ];
+      maintainers = lib.teams.android.members;
+    };
   };
 
   binutils = wrapBintoolsWith {
diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index f7ffb0745070..3fd4b5f66527 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -53,7 +53,7 @@ let
     };
 in
 
-{
+lib.recurseIntoAttrs {
   "21" = makeNdkPkgs "21.0.6113669" pkgs.llvmPackages_14; # "9"
   "23" = makeNdkPkgs "23.1.7779620" pkgs.llvmPackages_14; # "12"
   # Versions below 24 use a version not available in nixpkgs/old version which could be removed in the near future so use 14 for them as this is only used to get the hardening flags.
diff --git a/pkgs/development/mobile/androidenv/default.nix b/pkgs/development/mobile/androidenv/default.nix
index 38084115c1c4..1b4f30a7f355 100644
--- a/pkgs/development/mobile/androidenv/default.nix
+++ b/pkgs/development/mobile/androidenv/default.nix
@@ -36,9 +36,6 @@ lib.recurseIntoAttrs rec {
     description = "Android SDK tools, packaged in Nixpkgs";
     license = lib.licenses.unfree;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      numinit
-      hadilq
-    ];
+    maintainers = lib.teams.android.members;
   };
 }
diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index 95af0ed528ce..18c2ed88387d 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -79,6 +79,6 @@ stdenv.mkDerivation rec {
       unicode-dfs-2015
     ];
     platforms = platforms.unix;
-    maintainers = with maintainers; [ primeos ];
+    maintainers = teams.android.members ++ (with maintainers; [ primeos ]);
   };
 }
