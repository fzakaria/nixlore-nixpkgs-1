From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gui-for-singbox: add update script
Date: Wed, 15 Jan 2025 11:08:07 +0000
Message-ID: <374018.patch.66336422e256@nixpkgs.nixlore.dev>
In-Reply-To: <374018@nixpkgs.nixlore.dev>
References: <374018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374018/commits/66336422e2568898c8f5309a98574e457089956d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-singbox/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index f69c6461165e..67b4d71e4388 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -12,8 +12,10 @@
   autoPatchelfHook,
   makeDesktopItem,
   copyDesktopItems,
-  replaceVars,
+  nix-update-script,
+  _experimental-update-script-combinators,
 }:
+
 let
   pname = "gui-for-singbox";
   version = "1.9.0";
@@ -65,8 +67,14 @@ let
     };
   });
 in
+
 buildGoModule {
-  inherit pname version src;
+  inherit
+    pname
+    version
+    src
+    frontend
+    ;
 
   patches = [ ./bridge.patch ];
 
@@ -127,6 +135,14 @@ buildGoModule {
     runHook postInstall
   '';
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (nix-update-script {
+      attrPath = "gui-for-singbox.frontend";
+      extraArgs = [ "--version=skip" ];
+    })
+  ];
+
   meta = {
     description = "SingBox GUI program developed by vue3 + wails";
     homepage = "https://github.com/GUI-for-Cores/GUI.for.SingBox";
