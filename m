From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] FIL-plugins: rename to fil-plugins
Date: Wed, 12 Jun 2024 04:42:56 +0000
Message-ID: <319219.patch.4b513942c1f6@nixpkgs.nixlore.dev>
In-Reply-To: <319219@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219/commits/4b513942c1f6b538960f21ec98fb225cef80ad1a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/FIL-plugins/default.nix             | 43 -------------------
 pkgs/by-name/fi/fil-plugins/package.nix       | 43 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 44 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/audio/FIL-plugins/default.nix
 create mode 100644 pkgs/by-name/fi/fil-plugins/package.nix

diff --git a/pkgs/applications/audio/FIL-plugins/default.nix b/pkgs/applications/audio/FIL-plugins/default.nix
deleted file mode 100644
index 7aec4cff3558..000000000000
--- a/pkgs/applications/audio/FIL-plugins/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, ladspaH
-}:
-
-stdenv.mkDerivation rec {
-  pname = "FIL-plugins";
-  version = "0.3.0";
-
-  src = fetchurl {
-    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
-    hash = "sha256-HAvycSEZZfZwoVp3g7QWcwfbdyZKwWJKBuVmeWTajuk=";
-  };
-
-  buildInputs = [ ladspaH ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace /usr/lib/ladspa "$out/lib/ladspa" \
-      --replace g++             "$CXX"
-  '';
-
-  preInstall = ''
-    mkdir -p "$out/lib/ladspa"
-  '';
-
-  meta = {
-    description = "Four-band parametric equaliser, which has the nice property of being stable even while parameters are being changed";
-    longDescription = ''
-      Each section has an active/bypass switch, frequency, bandwidth and gain controls.
-      There is also a global bypass switch and gain control.
-      The 2nd order resonant filters are implemented using a Mitra-Regalia style lattice filter.
-      All switches and controls are internally smoothed, so they can be used 'live' whithout any clicks or zipper noises.
-      This should make this plugin a good candidate for use in systems that allow automation of plugin control ports, such as Ardour, or for stage use.
-    '';
-    version = version;
-    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/ladspa/index.html";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/fi/fil-plugins/package.nix b/pkgs/by-name/fi/fil-plugins/package.nix
new file mode 100644
index 000000000000..bd83f80b1071
--- /dev/null
+++ b/pkgs/by-name/fi/fil-plugins/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchurl
+, ladspaH
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fil-plugins";
+  version = "0.3.0";
+
+  src = fetchurl {
+    url = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    hash = "sha256-HAvycSEZZfZwoVp3g7QWcwfbdyZKwWJKBuVmeWTajuk=";
+  };
+
+  buildInputs = [ ladspaH ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace /usr/lib/ladspa "$out/lib/ladspa" \
+      --replace g++             "$CXX"
+  '';
+
+  preInstall = ''
+    mkdir -p "$out/lib/ladspa"
+  '';
+
+  meta = {
+    description = "Four-band parametric equaliser, which has the nice property of being stable even while parameters are being changed";
+    longDescription = ''
+      Each section has an active/bypass switch, frequency, bandwidth and gain controls.
+      There is also a global bypass switch and gain control.
+      The 2nd order resonant filters are implemented using a Mitra-Regalia style lattice filter.
+      All switches and controls are internally smoothed, so they can be used 'live' whithout any clicks or zipper noises.
+      This should make this plugin a good candidate for use in systems that allow automation of plugin control ports, such as Ardour, or for stage use.
+    '';
+    version = version;
+    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/ladspa/index.html";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ba4040cd869..fabc1572cdf0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -378,6 +378,7 @@ mapAliases ({
   fastnlo_toolkit = fastnlo-toolkit; # Added 2024-01-03
   inherit (luaPackages) fennel; # Added 2022-09-24
   fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H"; # preserve
+  FIL-plugins = fil-plugins; # Added 2024-06-12
   findimagedupes = throw "findimagedupes has been removed because the perl bindings are no longer compatible"; # Added 2023-07-10
   finger_bsd = bsd-finger;
   fingerd_bsd = bsd-fingerd;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04e0162158e6..b4fecaf29ebc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30600,8 +30600,6 @@ with pkgs;
 
   fig2dev = callPackage ../applications/graphics/fig2dev { };
 
-  FIL-plugins = callPackage ../applications/audio/FIL-plugins { };
-
   finalfrontier = callPackage ../applications/science/machine-learning/finalfrontier {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
