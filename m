From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gummy: add update script, use cmakeFeature
Date: Tue, 22 Oct 2024 11:41:57 +0000
Message-ID: <350466.patch.fc5b713c20aa@nixpkgs.nixlore.dev>
In-Reply-To: <350466@nixpkgs.nixlore.dev>
References: <350466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350466/commits/fc5b713c20aa29309f55c491a0a761303b7358e7
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gummy/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gummy/package.nix b/pkgs/by-name/gu/gummy/package.nix
index 628d5e9e7d16..7761ece19897 100644
--- a/pkgs/by-name/gu/gummy/package.nix
+++ b/pkgs/by-name/gu/gummy/package.nix
@@ -14,6 +14,7 @@
 , fmt
 , nlohmann_json
 , spdlog
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,8 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DUDEV_DIR=${placeholder "out"}/lib/udev"
-    "-DUDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
+    (lib.mapAttrsToList lib.cmakeFeature {
+      "UDEV_DIR" = "${placeholder "out"}/lib/udev";
+      "UDEV_RULES_DIR" = "${placeholder "out"}/lib/udev/rules.d";
+    })
   ];
 
   # Fixes the "gummy start" command, without this it cannot find the binary.
@@ -65,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://codeberg.org/fusco/gummy";
