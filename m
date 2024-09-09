From: "cyewashish" <wawashish@cyekaivy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-desktop: 1.12.5 -> 1.13.2
Date: Mon, 09 Sep 2024 04:40:26 +0000
Message-ID: <340677.patch.9a2b57d1b88c@nixpkgs.nixlore.dev>
In-Reply-To: <340677@nixpkgs.nixlore.dev>
References: <340677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340677/commits/9a2b57d1b88c36fc954d7949b5001449aa63d52a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/session-desktop/default.nix       | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 11336d70eff7..7eafae046a5e 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -9,12 +9,12 @@
 }:
 
 let
-  version = "1.12.5";
+  version = "1.13.2";
   pname = "session-desktop";
 
   src = fetchurl {
     url = "https://github.com/oxen-io/session-desktop/releases/download/v${version}/session-desktop-linux-x86_64-${version}.AppImage";
-    hash = "sha256-5lE2jab9AK40j2rKYE8zFJr3a+drwCKnVmIZoihhJv8=";
+    hash = "sha256-71v6CvlKa4m1LPG07eGhPqkpK60X4VrafCQyfjQR3rs=";
   };
   appimage = appimageTools.wrapType2 { inherit version pname src; };
   appimage-contents = appimageTools.extractType2 { inherit version pname src; };
@@ -58,7 +58,10 @@ stdenvNoCC.mkDerivation {
     mainProgram = "session-desktop";
     homepage = "https://getsession.org/";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ alexnortung ];
+    maintainers = with maintainers; [
+      alexnortung
+      cyewashish
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
