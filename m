From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vym: use standard callPackage
Date: Sun, 13 Oct 2024 14:41:55 +0000
Message-ID: <348278.patch.17592f3f01ec@nixpkgs.nixlore.dev>
In-Reply-To: <348278@nixpkgs.nixlore.dev>
References: <348278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348278/commits/17592f3f01ec3250ad735b8089483c534f688c7d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/vym/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix        | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/vym/default.nix b/pkgs/applications/misc/vym/default.nix
index 8a550ac4a79f..b685a5e1d8af 100644
--- a/pkgs/applications/misc/vym/default.nix
+++ b/pkgs/applications/misc/vym/default.nix
@@ -3,15 +3,15 @@
 , cmake
 , fetchFromGitHub
 , pkg-config
-, qtbase
-, qtscript
-, qtsvg
 , substituteAll
 , unzip
-, wrapQtAppsHook
 , zip
+, qt5
 }:
 
+let
+  inherit (qt5) qtbase qtscript qtsvg wrapQtAppsHook;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vym";
   version = "2.9.26";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15df4f0cfde..3e7e728dddbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33402,7 +33402,7 @@ with pkgs;
 
   vwm = callPackage ../applications/window-managers/vwm { };
 
-  vym = libsForQt5.callPackage ../applications/misc/vym { };
+  vym = callPackage ../applications/misc/vym { };
 
   wad = callPackage ../tools/security/wad { };
 
