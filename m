From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glom: add bot-wxt1221 as maintainers
Date: Sat, 05 Oct 2024 14:53:48 +0000
Message-ID: <346684.patch.fb375fdea6ee@nixpkgs.nixlore.dev>
In-Reply-To: <346684@nixpkgs.nixlore.dev>
References: <346684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346684/commits/fb375fdea6eea985f44f0f61573c813605eb6d02
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glom/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glom/package.nix b/pkgs/by-name/gl/glom/package.nix
index dadc8283b792..6e617032bedf 100644
--- a/pkgs/by-name/gl/glom/package.nix
+++ b/pkgs/by-name/gl/glom/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     intltool
     (yelp-tools.override {
       python3 = python311;
-     })
+    })
     itstool
     doxygen
     graphviz
@@ -150,12 +150,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Easy-to-use database designer and user interface";
-    homepage = "http://www.glom.org/";
     license = with lib.licenses; [
       lgpl2
       gpl2
     ];
-    maintainers = lib.teams.gnome.members;
+    homepage = "https://gitlab.gnome.org/Archive/glom";
+    maintainers =
+      lib.teams.gnome.members
+      ++ (with lib.maintainers; [
+        bot-wxt1221
+      ]);
     platforms = lib.platforms.linux;
   };
 })
