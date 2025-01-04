From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiddify-app: fix incorrect license
Date: Sat, 04 Jan 2025 19:01:59 +0000
Message-ID: <370943.patch.eb37fdafdc6e@nixpkgs.nixlore.dev>
In-Reply-To: <370943@nixpkgs.nixlore.dev>
References: <370943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370943/commits/eb37fdafdc6ec888feb2aa69f35abb3c13fabcac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 172c4d65bc34..8e6cf9f695dd 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -66,7 +66,10 @@ let
       description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
       homepage = "https://hiddify.com";
       mainProgram = "HiddifyCli";
-      license = lib.licenses.cc-by-nc-sa-40;
+      license = with lib.licenses; [
+        unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-core/blob/f993a57755c37e08b02042037cbbf508c66c51f9/LICENSE.md#summary
+        gpl3Only
+      ];
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [ aucub ];
     };
@@ -174,7 +177,10 @@ flutter.buildFlutterApplication {
     description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
     homepage = "https://hiddify.com";
     mainProgram = "hiddify";
-    license = lib.licenses.cc-by-nc-sa-40;
+    license = with lib.licenses; [
+      unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3
+      gpl3Only
+    ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ aucub ];
   };
