From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] guitarix: stylistic changes
Date: Thu, 19 Sep 2024 22:32:17 +0000
Message-ID: <343140.patch.cff1562aff3c@nixpkgs.nixlore.dev>
In-Reply-To: <343140@nixpkgs.nixlore.dev>
References: <343140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343140/commits/cff1562aff3c64c5a2d436cca4e30451f6c9447d
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guitarix/package.nix | 55 +++++++++++-----------------
 1 file changed, 22 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
index 266dbff83cd0..cd81d8736b98 100644
--- a/pkgs/by-name/gu/guitarix/package.nix
+++ b/pkgs/by-name/gu/guitarix/package.nix
@@ -40,10 +40,6 @@
   optimizationSupport ? false, # Enable support for native CPU extensions
 }:
 
-let
-  inherit (lib) optional;
-in
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "guitarix";
   version = "0.46.0";
@@ -70,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # TODO: identify sets of optional dependencies and add corresponding parameters
   buildInputs = [
+    adwaita-icon-theme
     avahi
     bluez
     boost
@@ -81,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking.out
     glibmm
     gperf
-    adwaita-icon-theme
     gsettings-desktop-schemas
     gtk3
     gtkmm3
@@ -112,41 +108,34 @@ stdenv.mkDerivation (finalAttrs: {
     "--no-desktop-update"
     "--enable-nls"
     "--install-roboto-font"
-  ] ++ optional optimizationSupport "--optimization";
+  ] ++ lib.optional optimizationSupport "--optimization";
 
   env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
 
-  meta = with lib; {
+  meta = {
     description = "Virtual guitar amplifier for Linux running with JACK";
-    mainProgram = "guitarix";
-    longDescription = ''
-        guitarix is a virtual guitar amplifier for Linux running with
-      JACK (Jack Audio Connection Kit). It is free as in speech and
-      free as in beer. Its free sourcecode allows to build it for
-      other UNIX-like systems also, namely for BSD and for MacOSX.
-
-        It takes the signal from your guitar as any real amp would do:
-      as a mono-signal from your sound card. Your tone is processed by
-      a main amp and a rack-section. Both can be routed separately and
-      deliver a processed stereo-signal via JACK. You may fill the
-      rack with effects from more than 25 built-in modules spanning
-      from a simple noise-gate to brain-slashing modulation-fx like
-      flanger, phaser or auto-wah. Your signal is processed with
-      minimum latency. On any properly set-up Linux-system you do not
-      need to wait for more than 10 milli-seconds for your playing to
-      be delivered, processed by guitarix.
-
-        guitarix offers the range of sounds you would expect from a
-      full-featured universal guitar-amp. You can get crisp
-      clean-sounds, nice overdrive, fat distortion and a diversity of
-      crazy sounds never heard before.
-    '';
     homepage = "https://github.com/brummer10/guitarix";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "guitarix";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
       astsmtl
       lord-valen
     ];
-    platforms = platforms.linux;
+    longDescription = ''
+      Guitarix takes the signal from your guitar as any real amp would do: as a
+      mono-signal from your sound card. Your tone is processed by a main amp and
+      a rack-section. Both can be routed separately and deliver a processed
+      stereo-signal via JACK. You may fill the rack with effects from more than
+      25 built-in modules spanning from a simple noise-gate to brain-slashing
+      modulation-fx like flanger, phaser or auto-wah. Your signal is processed
+      with minimum latency. On a properly set-up Linux-system you do not need to
+      wait for more than 10 milliseconds for your playing to be delivered,
+      processed by guitarix.
+
+      Guitarix offers the range of sounds you would expect from a full-featured
+      universal guitar-amp. You can get crisp clean-sounds, nice overdrive, fat
+      distortion and a diversity of crazy sounds never heard before.
+    '';
   };
 })
