From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confy: 0.7.1 -> 0.8.0
Date: Sat, 11 Jan 2025 09:59:03 +0000
Message-ID: <372892.patch.4da0e1d3632e@nixpkgs.nixlore.dev>
In-Reply-To: <372892@nixpkgs.nixlore.dev>
References: <372892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372892/commits/4da0e1d3632e7528621c2743f7f13dd49dffbf0a
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confy/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/confy/package.nix b/pkgs/by-name/co/confy/package.nix
index 68fe0c31ffe7..1f2a8ab4f067 100644
--- a/pkgs/by-name/co/confy/package.nix
+++ b/pkgs/by-name/co/confy/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "confy";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromSourcehut {
     owner = "~fabrixxm";
     repo = "confy";
     rev = finalAttrs.version;
-    hash = "sha256-BXQDnRRt2Kuqc1Gwx6Ba6BoEWhICTCsWWkGlBsStyT8=";
+    hash = "sha256-lQZ9joLK6w+sIjCVOEHstnnQomUl2E4F8FXCZukMUkI=";
   };
 
   nativeBuildInputs = [
@@ -48,12 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     ))
   ];
 
-  postPatch = ''
-    substituteInPlace build-aux/meson/postinstall.py \
-      --replace-fail 'gtk-update-icon-cache' 'gtk4-update-icon-cache'
-    patchShebangs build-aux/meson/postinstall.py
-  '';
-
   meta = with lib; {
     changelog = "https://git.sr.ht/~fabrixxm/confy/refs/${finalAttrs.version}";
     description = "Conferences schedule viewer";
