From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bluez-alsa: migrate to by-name
Date: Wed, 27 Dec 2023 23:48:34 +0000
Message-ID: <277203.patch.02ec0a3dfce9@nixpkgs.nixlore.dev>
In-Reply-To: <277203@nixpkgs.nixlore.dev>
References: <277203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277203/commits/02ec0a3dfce920488fb8ca59dcd1db116a3512f8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez-alsa/package.nix      | 66 +++++++++++++++++++++
 pkgs/tools/bluetooth/bluez-alsa/default.nix | 66 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluez-alsa/package.nix
 delete mode 100644 pkgs/tools/bluetooth/bluez-alsa/default.nix

diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
new file mode 100644
index 000000000000..30ef73228b31
--- /dev/null
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -0,0 +1,66 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook
+, alsa-lib, bluez, glib, sbc, dbus
+
+# optional, but useful utils
+, readline, libbsd, ncurses
+
+# optional codecs
+, aacSupport ? true, fdk_aac
+# TODO: aptxSupport
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bluez-alsa";
+  version = "4.1.1";
+
+  src = fetchFromGitHub {
+    owner = "Arkq";
+    repo = "bluez-alsa";
+    rev = "v${version}";
+    sha256 = "sha256-oGaYiSkOhqfjUl+mHTs3gqFcxli3cgkRtT6tbjy3ht0=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook ];
+
+  buildInputs = [
+    alsa-lib bluez glib sbc dbus
+    readline libbsd ncurses
+  ]
+  ++ lib.optional aacSupport fdk_aac;
+
+  configureFlags = [
+    "--with-alsaplugindir=${placeholder "out"}/lib/alsa-lib"
+    "--with-dbusconfdir=${placeholder "out"}/share/dbus-1/system.d"
+    "--enable-rfcomm"
+    "--enable-hcitop"
+  ]
+  ++ lib.optional aacSupport "--enable-aac";
+
+  meta = with lib; {
+    description = "Bluez 5 Bluetooth Audio ALSA Backend";
+    longDescription = ''
+      Bluez-ALSA (BlueALSA) is an ALSA backend for Bluez 5 audio interface.
+      Bluez-ALSA registers all Bluetooth devices with audio profiles in Bluez
+      under a virtual ALSA PCM device called `bluealsa` that supports both
+      playback and capture.
+
+      Some backstory: Bluez 5 removed built-in support for ALSA in favor of a
+      generic interface for 3rd party appliations. Thereafter, PulseAudio
+      implemented a backend for that interface and became the only way to get
+      Bluetooth audio with Bluez 5. Users prefering ALSA stayed on Bluez 4.
+      However, Bluez 4 eventually became deprecated.
+
+      This package is a rebirth of a direct interface between ALSA and Bluez 5,
+      that, unlike PulseAudio, provides KISS near-metal-like experience. It is
+      not possible to run BluezALSA and PulseAudio Bluetooth at the same time
+      due to limitations in Bluez, but it is possible to run PulseAudio over
+      BluezALSA if you disable `bluetooth-discover` and `bluez5-discover`
+      modules in PA and configure it to play/capture sound over `bluealsa` PCM.
+    '';
+    homepage = src.meta.homepage;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.oxij ];
+  };
+
+}
diff --git a/pkgs/tools/bluetooth/bluez-alsa/default.nix b/pkgs/tools/bluetooth/bluez-alsa/default.nix
deleted file mode 100644
index 30ef73228b31..000000000000
--- a/pkgs/tools/bluetooth/bluez-alsa/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook
-, alsa-lib, bluez, glib, sbc, dbus
-
-# optional, but useful utils
-, readline, libbsd, ncurses
-
-# optional codecs
-, aacSupport ? true, fdk_aac
-# TODO: aptxSupport
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bluez-alsa";
-  version = "4.1.1";
-
-  src = fetchFromGitHub {
-    owner = "Arkq";
-    repo = "bluez-alsa";
-    rev = "v${version}";
-    sha256 = "sha256-oGaYiSkOhqfjUl+mHTs3gqFcxli3cgkRtT6tbjy3ht0=";
-  };
-
-  nativeBuildInputs = [ pkg-config autoreconfHook ];
-
-  buildInputs = [
-    alsa-lib bluez glib sbc dbus
-    readline libbsd ncurses
-  ]
-  ++ lib.optional aacSupport fdk_aac;
-
-  configureFlags = [
-    "--with-alsaplugindir=${placeholder "out"}/lib/alsa-lib"
-    "--with-dbusconfdir=${placeholder "out"}/share/dbus-1/system.d"
-    "--enable-rfcomm"
-    "--enable-hcitop"
-  ]
-  ++ lib.optional aacSupport "--enable-aac";
-
-  meta = with lib; {
-    description = "Bluez 5 Bluetooth Audio ALSA Backend";
-    longDescription = ''
-      Bluez-ALSA (BlueALSA) is an ALSA backend for Bluez 5 audio interface.
-      Bluez-ALSA registers all Bluetooth devices with audio profiles in Bluez
-      under a virtual ALSA PCM device called `bluealsa` that supports both
-      playback and capture.
-
-      Some backstory: Bluez 5 removed built-in support for ALSA in favor of a
-      generic interface for 3rd party appliations. Thereafter, PulseAudio
-      implemented a backend for that interface and became the only way to get
-      Bluetooth audio with Bluez 5. Users prefering ALSA stayed on Bluez 4.
-      However, Bluez 4 eventually became deprecated.
-
-      This package is a rebirth of a direct interface between ALSA and Bluez 5,
-      that, unlike PulseAudio, provides KISS near-metal-like experience. It is
-      not possible to run BluezALSA and PulseAudio Bluetooth at the same time
-      due to limitations in Bluez, but it is possible to run PulseAudio over
-      BluezALSA if you disable `bluetooth-discover` and `bluez5-discover`
-      modules in PA and configure it to play/capture sound over `bluealsa` PCM.
-    '';
-    homepage = src.meta.homepage;
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.oxij ];
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5c2aaabbb21..ea3361173f21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4471,8 +4471,6 @@ with pkgs;
 
   blockdiag = with python3Packages; toPythonApplication blockdiag;
 
-  bluez-alsa = callPackage ../tools/bluetooth/bluez-alsa { };
-
   bluez-tools = callPackage ../tools/bluetooth/bluez-tools { };
 
   bmon = callPackage ../tools/misc/bmon { };
