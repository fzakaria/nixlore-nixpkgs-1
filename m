From: "Ameya Shenoy" <shenoy.ameya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: 2.2-unstable-2024-05-14 -> 2.2.3
Date: Thu, 17 Apr 2025 05:25:13 +0000
Message-ID: <399386.patch.1ed75eb022ca@nixpkgs.nixlore.dev>
In-Reply-To: <399386@nixpkgs.nixlore.dev>
References: <399386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399386/commits/1ed75eb022caf6d5c14df00b2d8d036d40649baa
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ameya Shenoy <shenoy.ameya@gmail.com>
---
 pkgs/by-name/es/espanso/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 4f1ee62bf05b..07362c3e51f8 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -29,19 +29,18 @@
 assert stdenv.hostPlatform.isLinux -> x11Support != waylandSupport;
 assert stdenv.hostPlatform.isDarwin -> !x11Support;
 assert stdenv.hostPlatform.isDarwin -> !waylandSupport;
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "espanso";
-  version = "2.2-unstable-2024-05-14";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "espanso";
     repo = "espanso";
-    rev = "8daadcc949c35a7b7aa20b7f544fdcff83e2c5f7";
-    hash = "sha256-4MArENBmX6tDVLZE1O8cuJe7A0R+sLZoxBkDvIwIVZ4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HpZ1uWVwpjDEwgXOOiDDBCCfCITeRqa8oAJd7WGptWQ=";
   };
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-2Hf492/xZ/QGqDYbjiZep/FX8bPyEuoxkMJ4qnMqu+c=";
+  cargoHash = "sha256-oKbNwiA6aSHbNnkCPiPlzPcpgZ6pxCOw9hwmkwC/zi4=";
 
   nativeBuildInputs = [
     extra-cmake-modules
@@ -132,7 +131,6 @@ rustPlatform.buildRustPackage {
   passthru.tests.version = testers.testVersion {
     package = espanso;
     # remove when updating to a release version
-    version = "2.2.1";
   };
 
   meta = with lib; {
@@ -151,4 +149,4 @@ rustPlatform.buildRustPackage {
       Espanso detects when you type a keyword and replaces it while you're typing.
     '';
   };
-}
+})
