From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ladspaPlugins: fix cross-compilation for aarch64
Date: Fri, 10 Jan 2025 16:32:08 +0000
Message-ID: <372700.patch.81806a9294ea@nixpkgs.nixlore.dev>
In-Reply-To: <372700@nixpkgs.nixlore.dev>
References: <372700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372700/commits/81806a9294ea300a3e0161b9e0901b6a156361f4
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/applications/audio/ladspa-plugins/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/ladspa-plugins/default.nix b/pkgs/applications/audio/ladspa-plugins/default.nix
index 3544d18878d0..2548696fb9a5 100644
--- a/pkgs/applications/audio/ladspa-plugins/default.nix
+++ b/pkgs/applications/audio/ladspa-plugins/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  automake,
   fftw,
   ladspaH,
   libxml2,
@@ -25,19 +24,20 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    perlPackages.perl
+    perlPackages.XMLParser
   ];
   buildInputs = [
     fftw
     ladspaH
     libxml2
-    perlPackages.perl
-    perlPackages.XMLParser
   ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
-    patchShebangs ./metadata/
-    cp ${automake}/share/automake-*/mkinstalldirs .
+    substituteInPlace util/Makefile.am --replace-fail "ranlib" "$RANLIB"
+    substituteInPlace gsm/Makefile.am --replace-fail "ranlib" "$RANLIB"
+    substituteInPlace gverb/Makefile.am --replace-fail "ranlib" "$RANLIB"
   '';
 
   meta = with lib; {
