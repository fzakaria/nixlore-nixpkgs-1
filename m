From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gui-for-singbox: add update script
Date: Sat, 15 Feb 2025 01:50:19 +0000
Message-ID: <382195.patch.7a7bc19384c1@nixpkgs.nixlore.dev>
In-Reply-To: <382195@nixpkgs.nixlore.dev>
References: <382195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382195/commits/7a7bc19384c1798c4a530d62c0260be987309baa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-singbox/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index 1ba42e4decf9..761a4bce8484 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -13,6 +13,7 @@
   makeDesktopItem,
   copyDesktopItems,
   replaceVars,
+  nix-update-script,
 }:
 let
   pname = "gui-for-singbox";
@@ -127,6 +128,16 @@ buildGoModule {
     runHook postInstall
   '';
 
+  passthru = {
+    inherit frontend;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
+  };
+
   meta = {
     description = "SingBox GUI program developed by vue3 + wails";
     homepage = "https://github.com/GUI-for-Cores/GUI.for.SingBox";
