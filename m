From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] portaudio: split outputs
Date: Mon, 31 Mar 2025 19:24:02 +0000
Message-ID: <394989.patch.a905a6921d8d@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/a905a6921d8d054a5e4a51afb34518873efd0ff7
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index e38da4029c5c..211cbfab39ff 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "portaudio";
   version = "19.7.0-unstable-2026-02-19";
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   src = fetchFromGitHub {
     owner = "PortAudio";
     repo = "portaudio";
@@ -35,10 +41,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
+  postPatch = ''
+    # remove prefix from library and include paths
+    substituteInPlace cmake/portaudio-2.0.pc.in \
+      --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' \
+                     'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' \
+                     'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     # fixup .pc file to find alsa library
     sed -i "s|-lasound|-L${lib.getLib alsa-lib}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
