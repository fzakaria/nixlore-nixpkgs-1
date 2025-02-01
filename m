From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hiddify-app: fix incorrect license
Date: Sat, 01 Feb 2025 02:37:30 +0000
Message-ID: <378420.patch.c74c0a47bc4a@nixpkgs.nixlore.dev>
In-Reply-To: <378420@nixpkgs.nixlore.dev>
References: <378420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378420/commits/c74c0a47bc4acaa7d8657edd6764cb87ccdd8ad5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 8bf513af5713..5f60da2c0e01 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -63,7 +63,10 @@ let
       description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
       homepage = "https://hiddify.com";
       mainProgram = "HiddifyCli";
-      license = lib.licenses.cc-by-nc-sa-40;
+      license = with lib.licenses; [
+        unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3
+        gpl3Only
+      ];
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [ ];
     };
@@ -146,7 +149,10 @@ flutter324.buildFlutterApplication {
     description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
     homepage = "https://hiddify.com";
     mainProgram = "hiddify";
-    license = lib.licenses.cc-by-nc-sa-40;
+    license = with lib.licenses; [
+      unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-app/blob/0f6b15057f626016fcd7a0c075f1c8c2f606110a/LICENSE.md#additional-conditions-to-gpl-v3
+      gpl3Only
+    ];
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];
   };
