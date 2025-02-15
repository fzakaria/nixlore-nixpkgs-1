From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hiddify-app: fix incorrect license
Date: Sat, 15 Feb 2025 15:12:02 +0000
Message-ID: <382335.patch.e30df5cdcc30@nixpkgs.nixlore.dev>
In-Reply-To: <382335@nixpkgs.nixlore.dev>
References: <382335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382335/commits/e30df5cdcc305849ef7d5e392d750239da750f49
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 8bf513af5713..716e5e8e74bf 100644
--- a/pkgs/by-name/hi/hiddify-app/package.nix
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -63,7 +63,10 @@ let
       description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
       homepage = "https://hiddify.com";
       mainProgram = "HiddifyCli";
-      license = lib.licenses.cc-by-nc-sa-40;
+      license = with lib.licenses; [
+        unfree # upstream adds non-free additional conditions. https://github.com/hiddify/hiddify-core/blob/f993a57755c37e08b02042037cbbf508c66c51f9/LICENSE.md#summary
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
