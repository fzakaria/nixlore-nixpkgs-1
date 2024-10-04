From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libcardiacarrest: nixfmt-rfc-style
Date: Fri, 04 Oct 2024 01:06:10 +0000
Message-ID: <346288.patch.4f3dbcc42a50@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/4f3dbcc42a509f41042188132cd23eae6af85b37
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/libcardiacarrest/default.nix | 52 ++++++++++++++++----------
 1 file changed, 32 insertions(+), 20 deletions(-)

diff --git a/pkgs/misc/libcardiacarrest/default.nix b/pkgs/misc/libcardiacarrest/default.nix
index 4c0d0fa97ad1..83b87ce3e2a0 100644
--- a/pkgs/misc/libcardiacarrest/default.nix
+++ b/pkgs/misc/libcardiacarrest/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, glib, libpulseaudio }:
+{
+  lib,
+  fetchFromGitHub,
+  glib,
+  libpulseaudio,
+  pkg-config,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libcardiacarrest";
@@ -11,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "0vrigwcw3g8zknqyznv6y3437ahn1w00gv3d303smmygr0p8bd94";
   };
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -25,22 +35,24 @@ stdenv.mkDerivation rec {
     moveToOutput $out/lib/cmake $dev
   '';
 
-  meta = with lib; src.meta // {
-    description = "Trivial implementation of libpulse PulseAudio library API";
-    longDescription = ''
-      libcardiacarrest is a trivial implementation of libpulse
-      PulseAudio library API that unconditionally (but gracefully)
-      fails to connect to the PulseAudio daemon and does nothing else.
-
-      apulse and pressureaudio (which uses apulse internally) are an
-      inspiration for this but unlike those two projects
-      libcardiacarrest is not an emulation layer, all it does is it
-      gracefully fails to provide the requested PulseAudio service
-      hoping the application would try something else (e.g. ALSA or
-      JACK).
-    '';
-    license = libpulseaudio.meta.license; # "same as PA headers"
-    maintainers = [ maintainers.oxij ]; # also the author
-  };
-
+  meta =
+    with lib;
+    src.meta
+    // {
+      description = "Trivial implementation of libpulse PulseAudio library API";
+      longDescription = ''
+        libcardiacarrest is a trivial implementation of libpulse
+        PulseAudio library API that unconditionally (but gracefully)
+        fails to connect to the PulseAudio daemon and does nothing else.
+
+        apulse and pressureaudio (which uses apulse internally) are an
+        inspiration for this but unlike those two projects
+        libcardiacarrest is not an emulation layer, all it does is it
+        gracefully fails to provide the requested PulseAudio service
+        hoping the application would try something else (e.g. ALSA or
+        JACK).
+      '';
+      license = libpulseaudio.meta.license; # "same as PA headers"
+      maintainers = [ maintainers.oxij ]; # also the author
+    };
 }
