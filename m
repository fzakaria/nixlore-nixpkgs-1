From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] chore: change to sri hash
Date: Sun, 04 May 2025 23:25:21 +0000
Message-ID: <404242.patch.3696e2795b12@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/3696e2795b12a437c694c4ee587d92eb3665ab85
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalar/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 84835a7604ad..5f4fe47c1ffb 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.scalar.com/linux/deb/x64";
-    hash = "sha256:05qixx9lqvw69wl1vmvfnnd3yv0hzpvsvy8h5g0i7rxcav95p2f1";
+    hash = "sha256-ZziTuqCuJcgRBLeF8ipXhI1vUmzfckvaEtA5BiYuCnA=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     runHook postUnpack
   '';
 
-  installPhase = ''    
+  installPhase = ''
     runHook preInstall
 
     mkdir -p $out/lib/${pname} $out/bin
@@ -51,9 +51,9 @@ stdenv.mkDerivation rec {
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
+      name = "scalar";
+      exec = "scalar %U";
+      icon = "scalar";
       desktopName = "Scalar";
       genericName = "API Platform";
       categories = [
