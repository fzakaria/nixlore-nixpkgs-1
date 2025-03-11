From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libfprint-tod: 1.90.7+git20210222+tod1 -> 1.94.9+tod1
Date: Tue, 11 Mar 2025 07:35:51 +0000
Message-ID: <388905.patch.930646f78353@nixpkgs.nixlore.dev>
In-Reply-To: <388905@nixpkgs.nixlore.dev>
References: <388905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388905/commits/930646f7835358f85aafb028939a1c2d0a56e55f
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes the build issue introduced by #388631.
---
 pkgs/by-name/li/libfprint-tod/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-tod/package.nix b/pkgs/by-name/li/libfprint-tod/package.nix
index 30f2b91864d7..6abda09a6eb3 100644
--- a/pkgs/by-name/li/libfprint-tod/package.nix
+++ b/pkgs/by-name/li/libfprint-tod/package.nix
@@ -13,7 +13,7 @@ libfprint.overrideAttrs (
     ...
   }:
   let
-    version = "1.90.7+git20210222+tod1";
+    version = "1.94.9+tod1";
   in
   {
     pname = "libfprint-tod";
@@ -24,18 +24,22 @@ libfprint.overrideAttrs (
       owner = "3v1n0";
       repo = "libfprint";
       rev = "v${version}";
-      sha256 = "0cj7iy5799pchyzqqncpkhibkq012g3bdpn18pfb19nm43svhn4j";
+      hash = "sha256-xkywuFbt8EFJOlIsSN2hhZfMUhywdgJ/uT17uiO3YV4=";
     };
 
     mesonFlags = [
       # Include virtual drivers for fprintd tests
       "-Ddrivers=all"
       "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
+      "-Dudev_rules_dir=${placeholder "out"}/lib/udev/rules.d"
     ];
 
     postPatch = ''
       ${postPatch}
-      patchShebangs ./tests/*.py ./tests/*.sh
+      patchShebangs \
+        ./libfprint/tod/tests/*.sh \
+        ./tests/*.py \
+        ./tests/*.sh \
     '';
 
     meta = with lib; {
