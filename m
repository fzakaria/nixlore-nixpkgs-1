From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fileshelter: 4.0.1 -> 6.2.0
Date: Mon, 21 Apr 2025 23:45:11 +0000
Message-ID: <400691.patch.03931cdc6cda@nixpkgs.nixlore.dev>
In-Reply-To: <400691@nixpkgs.nixlore.dev>
References: <400691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400691/commits/03931cdc6cda5eb972ee006a7d080443925d691a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/epoupon/fileshelter/compare/v4.0.1...v6.2.0
---
 pkgs/by-name/fi/fileshelter/package.nix | 33 +++++++++++++++----------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fi/fileshelter/package.nix b/pkgs/by-name/fi/fileshelter/package.nix
index 093348d39de2..5b13c3d073b5 100644
--- a/pkgs/by-name/fi/fileshelter/package.nix
+++ b/pkgs/by-name/fi/fileshelter/package.nix
@@ -2,50 +2,57 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  cmake,
   libzip,
   boost,
-  wt4,
+  wt,
   libconfig,
   pkg-config,
+  libarchive,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fileshelter";
-  version = "4.0.1";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "fileshelter";
-    rev = "v${version}";
-    sha256 = "07n70wwqj7lqdxs3wya1m8bwg8l6lgmmlfpwyv3r3s4dfzb1b3ka";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-21ANNJB7rbGAdlS7ELyGAEIjvK8biFlH27yVHrLKpwY=";
   };
 
+  postPatch = ''
+    sed -i '1i #include <algorithm>' src/fileshelter/ui/ShareCreateFormView.cpp
+  '';
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    autoreconfHook
+    cmake
     pkg-config
   ];
+
   buildInputs = [
     libzip
     boost
-    wt4
+    wt
     libconfig
+    libarchive
   ];
 
   NIX_LDFLAGS = "-lpthread";
 
   postInstall = ''
-    ln -s ${wt4}/share/Wt/resources $out/share/fileshelter/docroot/resources
+    ln -s ${wt}/share/Wt/resources $out/share/fileshelter/docroot/resources
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/epoupon/fileshelter";
     description = "FileShelter is a 'one-click' file sharing web application";
     mainProgram = "fileshelter";
-    maintainers = [ maintainers.willibutz ];
-    license = licenses.gpl3;
+    maintainers = [ lib.maintainers.willibutz ];
+    license = lib.licenses.gpl3;
     platforms = [ "x86_64-linux" ];
   };
-}
+})
