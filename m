From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rosegarden: 22.12.1 -> 24.12 changelog: https://rosegardenmusic.com/wiki/dev:24.12
Date: Fri, 06 Dec 2024 14:18:05 +0000
Message-ID: <362427.patch.3e65feb9c7e1@nixpkgs.nixlore.dev>
In-Reply-To: <362427@nixpkgs.nixlore.dev>
References: <362427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362427/commits/3e65feb9c7e1538beacd0aad078f31dc57f9c8b6
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/rosegarden/default.nix | 32 ++++++++++++++++---
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/rosegarden/default.nix b/pkgs/applications/audio/rosegarden/default.nix
index 57a7ca82254a..855a53287bf1 100644
--- a/pkgs/applications/audio/rosegarden/default.nix
+++ b/pkgs/applications/audio/rosegarden/default.nix
@@ -7,27 +7,36 @@
 , pkg-config
 , qttools
 , wrapQtAppsHook
+, alsa-lib
 , dssi
 , fftwSinglePrec
+, flac
+, glib
 , ladspaH
 , ladspaPlugins
 , libjack2
-, alsa-lib
 , liblo
+, libmpg123
+, libopus
 , libsamplerate
 , libsndfile
+, libsysprof-capture
+, libvorbis
+, lilv
+, lv2
 , lirc
 , lrdf
+, libogg
 , qtbase
 }:
 
 stdenv.mkDerivation rec {
   pname = "rosegarden";
-  version = "22.12.1";
+  version = "24.12";
 
   src = fetchurl {
-    url = "mirror://sourceforge/rosegarden/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-fqeif37lxJeBcI+cYVpRkZuJImSlmeZO3yzSNzPZkgY=";
+    url = "mirror://sourceforge/rosegarden/${pname}-${version}.tar.xz";
+    sha256 = "sha256-fz9mE2sJrxS9mZjkreTWIE1Fiv0WlHiP1tyzqW6/Fcw=";
   };
 
   postPhase = ''
@@ -37,18 +46,31 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake makedepend perl pkg-config qttools wrapQtAppsHook ];
 
   buildInputs = [
+    alsa-lib
     dssi
     fftwSinglePrec
+    flac
+    glib
     ladspaH
     ladspaPlugins
     libjack2
     liblo
+    libmpg123
+    libogg
+    libopus
     libsamplerate
     libsndfile
+    libsysprof-capture
+    libvorbis
+    lilv
+    lv2
     lirc
     lrdf
     qtbase
-    alsa-lib
+  ];
+
+  cmakeFlags = [ 
+    "-DLILV_INCLUDE_DIR=${lilv.dev}/include/lilv-0"
   ];
 
   meta = with lib; {
