From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] karlender: add passthru.updateScript
Date: Tue, 05 Nov 2024 10:48:05 +0000
Message-ID: <353793.patch.4dccc2cc9a55@nixpkgs.nixlore.dev>
In-Reply-To: <353793@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793/commits/4dccc2cc9a55ee704d3b11dcfcc1e90947dbd9ac
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlender/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
index e25507ec8f5c..7c3b1aad4505 100644
--- a/pkgs/by-name/ka/karlender/package.nix
+++ b/pkgs/by-name/ka/karlender/package.nix
@@ -8,6 +8,7 @@
   wrapGAppsHook4,
   glib,
   tzdata,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -53,12 +54,14 @@ rustPlatform.buildRustPackage rec {
     install -Dm444 target/gra-gen/data/codes.loers.Karlender.appdata.xml -t $out/share/metainfo/
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Mobile-friendly GTK calendar application";
     mainProgram = "karlender";
     homepage = "https://gitlab.com/floers/karlender";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ chuangzhu ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ chuangzhu ];
+    platforms = lib.platforms.linux;
   };
 }
