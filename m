From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] handheld-daemon-ui: get rid off 'with lib'
Date: Thu, 18 Apr 2024 10:40:40 +0000
Message-ID: <305027.patch.4f5a6840aed4@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/4f5a6840aed497f33ad61cd3a629288cde8c6dd2
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index a1131ea5c23d..92946c9fe0cd 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -30,13 +30,13 @@ appimageTools.wrapType2 {
     cp ${extractedFiles}/hhd-ui.png $iconDir
   '';
 
-  meta = with lib; {
-    description = "The main UI for the Handheld Daemon";
+  meta = {
+    description = "UI for the Handheld Daemon";
     homepage = "https://github.com/hhd-dev/hhd-ui";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ toast ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ toast ];
     mainProgram = "hhd-ui";
     platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
