From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zoom-us: add simple test
Date: Tue, 11 Feb 2025 21:12:53 +0000
Message-ID: <381281.patch.40f959785961@nixpkgs.nixlore.dev>
In-Reply-To: <381281@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281/commits/40f9597859616a590342cb96f1859bc195d17ec9
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test starts zoom with an Xvfb X server and
verifies that the "Zoom Workplace" window is created.
zoom is started with `prlimit` to avoid problems like
https://github.com/NixOS/nixpkgs/issues/371488 .

Note: During my experiments, it turned out that if certain
libraries are missing (I don't recall which ones),
then zoom still opens its Workplace window,
then immediatelly closes it again.
To reduce the likelihood of the test passing in
that scenario, another "sleep 20" is included.
---
 pkgs/by-name/zo/zoom-us/package.nix |  2 ++
 pkgs/by-name/zo/zoom-us/test.nix    | 44 +++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/zo/zoom-us/test.nix

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 7cc46715e99c..96419e7ad8b9 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -40,6 +40,7 @@
   pulseaudioSupport ? true,
   libpulseaudio,
   pulseaudio,
+  callPackage,
 }:
 
 let
@@ -220,6 +221,7 @@ stdenv.mkDerivation {
   dontPatchELF = true;
 
   passthru.updateScript = ./update.sh;
+  passthru.tests.startwindow = callPackage ./test.nix { };
 
   meta = with lib; {
     homepage = "https://zoom.us/";
diff --git a/pkgs/by-name/zo/zoom-us/test.nix b/pkgs/by-name/zo/zoom-us/test.nix
new file mode 100644
index 000000000000..98ededc27563
--- /dev/null
+++ b/pkgs/by-name/zo/zoom-us/test.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  xvfb-run,
+  zoom-us,
+  runCommand,
+  writeShellApplication,
+  xorg,
+}:
+
+let
+  testScript = writeShellApplication {
+    name = "zoom-us-test-script";
+    runtimeInputs = [
+      xorg.xwininfo
+      zoom-us
+    ];
+    text = ''
+      function is_zoom_window_present {
+        echo
+        xwininfo -root -tree  \
+            | sed 's/.*0x[0-9a-f]* \"\([^\"]*\)\".*/\1/; t; d'  \
+            | tee window-names
+        grep -q "Zoom Workplace" window-names
+      }
+      # don't let zoom eat all RAM, like it did
+      # https://github.com/NixOS/nixpkgs/issues/371488
+      prlimit --{as,data}=$((4*2**30)):$((4*2**30)) zoom-us &
+      for _ in {0..900} ; do
+        if is_zoom_window_present ; then
+          break
+        fi
+        sleep 1
+      done
+      # if libraries are missing, the window still appears,
+      # but disappears again immediatelly; check for that too:
+      sleep 20
+      is_zoom_window_present
+    '';
+  };
+in
+runCommand "zoom-us-test" { buildInputs = [ xvfb-run ]; } ''
+  HOME=$PWD xvfb-run ${lib.getExe testScript}
+  touch ${placeholder "out"}
+''
