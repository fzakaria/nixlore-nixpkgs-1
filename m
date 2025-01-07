From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mypaint: remove with lib
Date: Tue, 07 Jan 2025 07:52:56 +0000
Message-ID: <371714.patch.5188f97026c9@nixpkgs.nixlore.dev>
In-Reply-To: <371714@nixpkgs.nixlore.dev>
References: <371714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371714/commits/5188f97026c97829dbba65688c43b9d5bc32a8e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d399b903e91fd604e17db0530c225b3b99120388)
---
 pkgs/by-name/my/mypaint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index 2977a381c9f9..042f91cd50ce 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -138,11 +138,11 @@ buildPythonApplication rec {
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Graphics application for digital painters";
     homepage = "http://mypaint.org/";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ jtojnar ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ jtojnar ];
   };
 }
