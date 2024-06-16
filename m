From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amb-plugins: rename from AMB-plugins & refactor
Date: Sun, 16 Jun 2024 21:24:03 +0000
Message-ID: <320360.patch.2cea17f46868@nixpkgs.nixlore.dev>
In-Reply-To: <320360@nixpkgs.nixlore.dev>
References: <320360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320360/commits/2cea17f46868953bf1b0388e7c3c48cc03ce681e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/AMB-plugins/default.nix             | 34 -------------------
 pkgs/by-name/am/amb-plugins/package.nix       | 34 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 4 files changed, 35 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/audio/AMB-plugins/default.nix
 create mode 100644 pkgs/by-name/am/amb-plugins/package.nix

diff --git a/pkgs/applications/audio/AMB-plugins/default.nix b/pkgs/applications/audio/AMB-plugins/default.nix
deleted file mode 100644
index 97bd35264bb5..000000000000
--- a/pkgs/applications/audio/AMB-plugins/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchurl, ladspaH
-}:
-
-stdenv.mkDerivation rec {
-  pname = "AMB-plugins";
-  version = "0.8.1";
-  src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    sha256 = "0x4blm4visjqj0ndqr0cg776v3b7lvplpc8cgi9n51llhavn0jpl";
-  };
-
-  buildInputs = [ ladspaH ];
-
-  patchPhase = ''
-    sed -i 's@/usr/bin/install@install@g' Makefile
-    sed -i 's@/bin/rm@rm@g' Makefile
-    sed -i 's@/usr/lib/ladspa@$(out)/lib/ladspa@g' Makefile
-    sed -i 's@g++@$(CXX)@g' Makefile
-  '';
-
-  preInstall="mkdir -p $out/lib/ladspa";
-
-  meta = {
-    description = "Set of ambisonics ladspa plugins";
-    longDescription = ''
-      Mono and stereo to B-format panning, horizontal rotator, square, hexagon and cube decoders.
-    '';
-    version = version;
-    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/ladspa/index.html";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/am/amb-plugins/package.nix b/pkgs/by-name/am/amb-plugins/package.nix
new file mode 100644
index 000000000000..432d88f6d52d
--- /dev/null
+++ b/pkgs/by-name/am/amb-plugins/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchurl, ladspaH
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "amb-plugins";
+  version = "0.8.1";
+  src = fetchurl {
+    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/AMB-plugins-${finalAttrs.version}.tar.bz2";
+    sha256 = "0x4blm4visjqj0ndqr0cg776v3b7lvplpc8cgi9n51llhavn0jpl";
+  };
+
+  buildInputs = [ ladspaH ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '/usr/bin/install' 'install' \
+      --replace-fail '/bin/rm' 'rm' \
+      --replace-fail '/usr/lib/ladspa' '$(out)/lib/ladspa' \
+      --repalce-fail 'g++' '$(CXX)'
+  '';
+
+  preInstall="mkdir -p $out/lib/ladspa";
+
+  meta = {
+    description = "Set of ambisonics ladspa plugins";
+    longDescription = ''
+      Mono and stereo to B-format panning, horizontal rotator, square, hexagon and cube decoders.
+    '';
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/ladspa/index.html";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 93690b573020..7ada6d7cb615 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -105,6 +105,7 @@ mapAliases {
   alsaPlugins = alsa-plugins; # Added 2021-06-10
   alsaTools = alsa-tools; # Added 2021-06-10
   alsaUtils = alsa-utils; # Added 2021-06-10
+  AMB-plugins = amb-plugins; # Added 2024-06-12
   amtk = throw "amtk has been renamed to libgedit-amtk and is now maintained by Gedit Technology"; # Added 2023-12-31
   angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
   ansible_2_12 = throw "Ansible 2.12 goes end of life in 2023/05 and can't be supported throughout the 23.05 release cycle"; # Added 2023-05-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1463ac224a84..c5741545d503 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28275,8 +28275,6 @@ with pkgs;
   amarok = libsForQt5.callPackage ../applications/audio/amarok { };
   amarok-kf5 = amarok; # for compatibility
 
-  AMB-plugins = callPackage ../applications/audio/AMB-plugins { };
-
   ams-lv2 = callPackage ../applications/audio/ams-lv2 { };
 
   androidStudioPackages = recurseIntoAttrs
