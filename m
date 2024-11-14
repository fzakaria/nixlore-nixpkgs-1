From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fx-cast-bridge: disable on aarch64-linux
Date: Thu, 14 Nov 2024 19:48:59 +0000
Message-ID: <355984.patch.fd16dd7fe002@nixpkgs.nixlore.dev>
In-Reply-To: <355984@nixpkgs.nixlore.dev>
References: <355984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355984/commits/fd16dd7fe0022bf77e2e2a63b7438694df698649
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1e70bdd0bb231cfdcf3536295b1773759ed2fb5)
---
 pkgs/by-name/fx/fx-cast-bridge/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fx/fx-cast-bridge/package.nix b/pkgs/by-name/fx/fx-cast-bridge/package.nix
index a915cdd360fe..99e7e80a9431 100644
--- a/pkgs/by-name/fx/fx-cast-bridge/package.nix
+++ b/pkgs/by-name/fx/fx-cast-bridge/package.nix
@@ -5,6 +5,7 @@
   avahi-compat,
   nodejs_18,
   python3,
+  stdenv,
 }:
 
 buildNpmPackage rec {
@@ -55,11 +56,17 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Implementation of the Chrome Sender API (Chromecast) within Firefox";
     homepage = "https://hensm.github.io/fx_cast/";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ]; # aarch64-linux wasn't support in upstream according to README
+    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "fx_cast_bridge";
   };
 }
