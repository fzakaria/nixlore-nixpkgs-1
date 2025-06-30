From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] refac: Move autoPatchelfHook to distribution
Date: Mon, 30 Jun 2025 15:14:40 +0000
Message-ID: <421273.patch.aa0748213aff@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/aa0748213affa8e98c56c129672006d4408fc422
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index bbeef0e150ac..a6d758a9065d 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -9,7 +9,6 @@
   yarnBuildHook,
   yarnConfigHook,
   yarnInstallHook,
-  autoPatchelfHook,
 
   ## Needed for Executing package.json scripts
   nodejs_22,
@@ -24,6 +23,7 @@
 
   ## Needed for Distribution
   makeWrapper,
+  autoPatchelfHook,
   makeDesktopItem,
   copyDesktopItems,
 
@@ -92,7 +92,6 @@ stdenv.mkDerivation rec {
     yarnConfigHook
     yarnBuildHook
     yarnInstallHook
-    autoPatchelfHook
 
     ## Needed for Executing package.json scripts
     nodejs
@@ -100,6 +99,7 @@ stdenv.mkDerivation rec {
 
     ## Needed for Distribution
     makeWrapper
+    autoPatchelfHook
     copyDesktopItems
 
     ## Needed for Compiling the native modules
