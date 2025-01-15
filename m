From: "Joseph Finlayson" <joseph.finlayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simplenote: 2.22.2 -> 2.23.2
Date: Wed, 15 Jan 2025 07:53:34 +0000
Message-ID: <373955.patch.7cb83a9460e6@nixpkgs.nixlore.dev>
In-Reply-To: <373955@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955/commits/7cb83a9460e6fceb0732782df5b14ed69453af35
X-GitHub-Login: josephfinlayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplenote/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index b69ea4cc3b69..9c3cc0b22e46 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -8,11 +8,11 @@
 
 let
   pname = "simplenote";
-  version = "2.22.2";
+  version = "2.23.2";
 
   src = fetchurl {
     url = "https://github.com/Automattic/simplenote-electron/releases/download/v${version}/Simplenote-linux-${version}-x86_64.AppImage";
-    sha512 = "4aTMCbnURlJqgZqSqU/b3HTaWDp3FzFhWcES1ANxElNumfUs7IBdCGroyiumBUbQQb+4NG+Yj0kCKuVBjVXZXQ==";
+    hash = "sha512-m2Z1XlIdnxMgnHu6YWKZAp4Nwe1UaOyodtiKhy4/xvPwU2c8z4iBQHjgPoeAwnWJNQ/9JazPgBoP7W5oIMHLCg==";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
@@ -47,11 +47,12 @@ appimageTools.wrapType2 {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "The simplest way to keep notes";
     homepage = "https://github.com/Automattic/simplenote-electron";
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ josephfinlayson ];
+    maintainers = with lib.maintainers; [ josephfinlayson ];
+    changelog = "https://github.com/Automattic/simplenote-electron/releases/tag/v${version}/RELEASE-NOTES.md";
   };
 }
