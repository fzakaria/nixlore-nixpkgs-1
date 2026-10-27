From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/42] anilibria-winmaclinux: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:26 +0000
Message-ID: <579597.patch.c80fba91dbe5@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/c80fba91dbe5f9ae6ededa95b77e6ce72341933c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091926.srZWJg1RYCM_qVvUh-ioX8jw57Vh8tsajXjN72kHdLA@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/an/anilibria-winmaclinux/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anilibria-winmaclinux/package.nix b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
index 59a61f2d4545..1b2fdb7ff8a7 100644
--- a/pkgs/by-name/an/anilibria-winmaclinux/package.nix
+++ b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
@@ -83,11 +83,15 @@ stdenv.mkDerivation (finalAttrs: {
     gstreamer
   ]);
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications
-    mv $out/AniLiberty.app $out/Applications/
-    makeWrapper $out/Applications/AniLiberty.app/Contents/MacOS/AniLiberty $out/bin/${finalAttrs.meta.mainProgram}
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 $src/tv.anilibria.anilibria.appdata.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir $out/Applications
+      mv $out/AniLiberty.app $out/Applications/
+      makeWrapper $out/Applications/AniLiberty.app/Contents/MacOS/AniLiberty $out/bin/${finalAttrs.meta.mainProgram}
+    '';
 
   desktopItems = [
     (makeDesktopItem {
