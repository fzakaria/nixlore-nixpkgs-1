From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] simulide_1_2_0: init at 1.2.0-RC1
Date: Mon, 09 Dec 2024 11:24:09 +0000
Message-ID: <363538.patch.1169ee8c6c0a@nixpkgs.nixlore.dev>
In-Reply-To: <363538@nixpkgs.nixlore.dev>
References: <363538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363538/commits/1169ee8c6c0a66a4c3def5f774609f4c30bddfe2
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 15 +++++++++++++--
 pkgs/top-level/all-packages.nix      |  1 +
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 0968f1f978b8..60a4bec5c4b3 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -37,6 +37,16 @@ let
         inherit rev;
       };
     };
+    "1.2.0" = rec {
+      release = "RC1";
+      rev = "da3a925491fab9fa2a8633d18e45f8e1b576c9d2";
+      src = fetchFromGitHub {
+        owner = "eeTools";
+        repo = "SimulIDE-dev";
+        hash = "sha256-6Gh0efBizDK1rUNkyU+/ysj7QwkAs3kTA1mQZYFb/pI=";
+        inherit rev;
+      };
+    };
   };
 in
 
@@ -71,6 +81,7 @@ let
         cp simulide $out/bin/simulide
       '';
 
+  release' = lib.optionalString (lib.versionOlder versionNum "1.2.0") "-" + release;
 in
 
 stdenv.mkDerivation {
@@ -84,9 +95,9 @@ stdenv.mkDerivation {
       -e "s|^Icon=.*$|Icon=simulide|"
 
     # Note: older versions don't have REV_NO
-    sed -i SimulIDE.pro \
+    sed -i SimulIDE.pr* \
       -e "s|^VERSION = .*$|VERSION = ${versionNum}|" \
-      -e "s|^RELEASE = .*$|RELEASE = -${release}|" \
+      -e "s|^RELEASE = .*$|RELEASE = ${release'}|" \
       -e "s|^REV_NO = .*$|REV_NO = ${rev}|" \
       -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1e7af5684de..3850c71575f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17719,6 +17719,7 @@ with pkgs;
   simulide_0_4_15 = callPackage ../by-name/si/simulide/package.nix { versionNum = "0.4.15"; };
   simulide_1_0_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.0.0"; };
   simulide_1_1_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.1.0"; };
+  simulide_1_2_0 = callPackage ../by-name/si/simulide/package.nix { versionNum = "1.2.0"; };
 
   eagle = libsForQt5.callPackage ../applications/science/electronics/eagle/eagle.nix { };
 
