From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: 0.23.17 -> 0.24.2
Date: Sat, 29 Mar 2025 16:56:42 +0000
Message-ID: <394369.patch.806e567e567e@nixpkgs.nixlore.dev>
In-Reply-To: <394369@nixpkgs.nixlore.dev>
References: <394369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394369/commits/806e567e567e35eb80ad882c15ba4512c2ced4ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* replace the patch revert with substituteInPlace calls
* remove the boost dependency

(cherry picked from commit 374a5699ea7a2db3f9ed86950d98e0840e9f4f65)
---
 pkgs/servers/mpd/default.nix | 44 +++++++++++++++++-------------------
 1 file changed, 21 insertions(+), 23 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 808b04d6687e..158d0cc142e4 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -2,13 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   meson,
   ninja,
   pkg-config,
   glib,
   systemd,
-  boost,
   fmt,
   buildPackages,
   # Darwin inputs
@@ -202,30 +200,18 @@ let
     in
     stdenv.mkDerivation rec {
       pname = "mpd";
-      version = "0.23.17";
+      version = "0.24.2";
 
       src = fetchFromGitHub {
         owner = "MusicPlayerDaemon";
         repo = "MPD";
         rev = "v${version}";
-        sha256 = "sha256-1+eVLvwMp6mR38y39wV73rhPA998ip7clyyKcJ008z0=";
+        sha256 = "sha256-6wEFgiMsEoWvmfH609d+UZY7jzqDoNmXalpHBipqTN0=";
       };
 
-      patches = [
-        # Revert of https://github.com/MusicPlayerDaemon/MPD/commit/0aeda01ba6d22a8d9fc583faa67ffc6473869a43
-        # We use a yajl fork that fixed this issue in the pkg-config manifest
-        (fetchpatch2 {
-          name = "revert-yajl-include-fix.patch";
-          url = "https://github.com/MusicPlayerDaemon/MPD/commit/0aeda01ba6d22a8d9fc583faa67ffc6473869a43.diff";
-          hash = "sha256-p/sYvWpr0GTw8gjt+W9FQysadOK/QOUp81ykTI50UYg=";
-          revert = true;
-        })
-      ];
-
       buildInputs =
         [
           glib
-          boost
           fmt
           # According to the configurePhase of meson, gtest is considered a
           # runtime dependency. Quoting:
@@ -248,13 +234,25 @@ let
       depsBuildBuild = [ buildPackages.stdenv.cc ];
 
       postPatch =
-        lib.optionalString
-          (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
-          ''
-            substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
-              --replace kAudioObjectPropertyElement{Main,Master} \
-              --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
-          '';
+        ''
+          # Basically a revert of https://github.com/MusicPlayerDaemon/MPD/commit/0aeda01ba6d22a8d9fc583faa67ffc6473869a43
+          # We use a yajl fork that fixed this issue in the pkg-config manifest
+          substituteInPlace \
+            src/lib/yajl/Callbacks.hxx \
+            src/lib/yajl/Handle.hxx \
+            --replace-fail "<yajl_parse.h>" "<yajl/yajl_parse.h>"
+          substituteInPlace \
+            src/lib/yajl/Gen.hxx \
+            --replace-fail "<yajl_gen.h>" "<yajl/yajl_gen.h>"
+        ''
+        +
+          lib.optionalString
+            (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
+            ''
+              substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
+                --replace kAudioObjectPropertyElement{Main,Master} \
+                --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
+            '';
 
       # Otherwise, the meson log says:
       #
