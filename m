From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] portfolio: don't depend on swt (not needed at all)
Date: Mon, 07 Oct 2024 06:45:47 +0000
Message-ID: <347022.patch.7c16395c9f1c@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022/commits/7c16395c9f1ce5b300a8a80625bc5d98b7102f99
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index c73b6985f341..6d8d826007d2 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -9,7 +9,6 @@
   makeDesktopItem,
   openjdk17,
   stdenvNoCC,
-  swt,
   webkitgtk_4_0,
   wrapGAppsHook3,
   gitUpdater,
@@ -29,7 +28,6 @@ let
     glib-networking
     gtk3
     libsecret
-    swt
     webkitgtk_4_0
   ];
 in
@@ -56,7 +54,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
       --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
-      --prefix CLASSPATH : "${swt}/jars/swt.jar" \
       --prefix PATH : ${openjdk17}/bin
 
     # Create desktop item
