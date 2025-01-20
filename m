From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] WIP: liquidsoap
Date: Mon, 20 Jan 2025 21:47:44 +0000
Message-ID: <375385.patch.1221e8dc4c59@nixpkgs.nixlore.dev>
In-Reply-To: <375385@nixpkgs.nixlore.dev>
References: <375385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375385/commits/1221e8dc4c5919328a5ee93310c823ba1a228516
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/liquidsoap/full.nix | 46 +++++++++++++++++++---------
 pkgs/top-level/all-packages.nix      |  1 -
 2 files changed, 32 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index 0d526b2ce6aa..9f430f3bf122 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -23,7 +23,7 @@
 
 let
   pname = "liquidsoap";
-  version = "2.2.5";
+  version = "2.3.0";
 in
 stdenv.mkDerivation {
   inherit pname version;
@@ -31,8 +31,10 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "liquidsoap";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-o3P7oTizO2l2WkB4LormZ/Ses5jZOpgQ1r1zB1Y3Bjs=";
+    # tag = "v${version}";
+    # hash = "sha256-wNOENkIQw8LWfceI24aa8Ja3ZkePgTIGdIpGgqs/3Ss=";
+    rev = "c0cd13a1f58164d2cab8cb322b90a24064beda17";
+    hash = "sha256-5GTUEQX0rntVw0cNIyTtCMBmAbWVhHhjwhobWpA83kc=";
   };
 
   postPatch = ''
@@ -87,64 +89,80 @@ stdenv.mkDerivation {
     ocamlPackages.dtools
     ocamlPackages.duppy
     ocamlPackages.mm
+    ocamlPackages.re
+    # ocamlPackages.ocaml_pcre
     ocamlPackages.ocurl
-    ocamlPackages.ocaml_pcre
     ocamlPackages.cry
     ocamlPackages.camomile
     ocamlPackages.uri
     ocamlPackages.fileutils
-    ocamlPackages.magic-mime
-    ocamlPackages.menhir # liquidsoap-lang
     ocamlPackages.menhirLib
+    ocamlPackages.mem_usage
     ocamlPackages.metadata
+    ocamlPackages.magic-mime
     ocamlPackages.dune-build-info
-    ocamlPackages.re
-    ocamlPackages.sedlex # liquidsoap-lang
     ocamlPackages.ppx_string
-
-    # Recommended dependencies
-    ocamlPackages.ffmpeg
+    ## Liquidoap-lang
+    ocamlPackages.saturn_lockfree
+    ocamlPackages.ppx_hash
+    ocamlPackages.sedlex
+    # ocamlPackages.menhir
+    ocamlPackages.xml-light
 
     # Optional dependencies
     ocamlPackages.alsa
     ocamlPackages.ao
     ocamlPackages.bjack
     ocamlPackages.camlimages
+    ocamlPackages.ctypes-foreign
     ocamlPackages.dssi
     ocamlPackages.faad
     ocamlPackages.fdkaac
+    ocamlPackages.ffmpeg
     ocamlPackages.flac
     ocamlPackages.frei0r
     ocamlPackages.gd
     ocamlPackages.graphics
-    # ocamlPackages.gstreamer # Broken but advertised feature
     ocamlPackages.imagelib
     ocamlPackages.inotify
+    # ocamlPackages.irc-client-unix # Missing
+    # ocamlPackages.jemalloc # Missing
     ocamlPackages.ladspa
     ocamlPackages.lame
     ocamlPackages.lastfm
     ocamlPackages.lilv
     ocamlPackages.lo
     ocamlPackages.mad
+    ocamlPackages.memtrace
     ocamlPackages.ogg
     ocamlPackages.opus
+    # ocamlPackages.osc-unix # Missing
     ocamlPackages.portaudio
     ocamlPackages.posix-time2
     ocamlPackages.pulseaudio
+    ## prometheus-liquidsoap # Missing
     ocamlPackages.samplerate
     ocamlPackages.shine
     ocamlPackages.soundtouch
     ocamlPackages.speex
+    # ocamlPackages.sqlite3 # Missing
     ocamlPackages.srt
     ocamlPackages.ssl
-    ocamlPackages.taglib
+    ## tls-liquidsoap
+    ocamlPackages.tls
+    ocamlPackages.ca-certs
+    ocamlPackages.mirage-crypto-rng
+    ocamlPackages.cstruct
+    ##
     ocamlPackages.theora
+    ## sdl-liquidsoap
     ocamlPackages.tsdl
     ocamlPackages.tsdl-image
     ocamlPackages.tsdl-ttf
+    ##
     ocamlPackages.vorbis
-    ocamlPackages.xmlplaylist
     ocamlPackages.yaml
+    ocamlPackages.xmlplaylist
   ];
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a8d19909f4c..2dad0881edb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3980,7 +3980,6 @@ with pkgs;
 
   liquidsoap = callPackage ../tools/audio/liquidsoap/full.nix {
     ffmpeg = ffmpeg_6-full;
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
   lldpd = callPackage ../tools/networking/lldpd {
