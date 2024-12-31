From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hiddify-app: fix incorrect license
Date: Tue, 31 Dec 2024 18:37:01 +0000
Message-ID: <369740.patch.fcfd8cca9dab@nixpkgs.nixlore.dev>
In-Reply-To: <369740@nixpkgs.nixlore.dev>
References: <369740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369740/commits/fcfd8cca9dabb281c014b5420bcb731b549f12fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiddify-app/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
index 88ce64869f5c..d948f3483e70 100644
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
       maintainers = with lib.maintainers; [ aucub ];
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
     maintainers = with lib.maintainers; [ aucub ];
   };
