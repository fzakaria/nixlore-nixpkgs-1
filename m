From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vmpk: move to pkgs/by-name
Date: Sat, 25 Jan 2025 09:55:20 +0000
Message-ID: <376633.patch.20775195500f@nixpkgs.nixlore.dev>
In-Reply-To: <376633@nixpkgs.nixlore.dev>
References: <376633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376633/commits/20775195500f784d1f2b6a5945e166446769acf0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vmpk/default.nix | 47 ------------------------
 pkgs/by-name/vm/vmpk/package.nix         | 47 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/audio/vmpk/default.nix
 create mode 100644 pkgs/by-name/vm/vmpk/package.nix

diff --git a/pkgs/applications/audio/vmpk/default.nix b/pkgs/applications/audio/vmpk/default.nix
deleted file mode 100644
index 7201030bac35..000000000000
--- a/pkgs/applications/audio/vmpk/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  cmake,
-  pkg-config,
-  qttools,
-  qtx11extras,
-  drumstick,
-  docbook-xsl-nons,
-}:
-
-mkDerivation rec {
-  pname = "vmpk";
-  version = "0.8.8";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-+NjTcszb1KXGynIcCf4IEDvN4f8pgXtR1TksxGR5ZHQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    docbook-xsl-nons
-  ];
-
-  buildInputs = [
-    drumstick
-    qtx11extras
-  ];
-
-  postInstall = ''
-    # vmpk drumstickLocales looks here:
-    ln -s ${drumstick}/share/drumstick $out/share/
-  '';
-
-  meta = with lib; {
-    description = "Virtual MIDI Piano Keyboard";
-    mainProgram = "vmpk";
-    homepage = "http://vmpk.sourceforge.net/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/vm/vmpk/package.nix b/pkgs/by-name/vm/vmpk/package.nix
new file mode 100644
index 000000000000..2920105542cc
--- /dev/null
+++ b/pkgs/by-name/vm/vmpk/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  cmake,
+  pkg-config,
+  qt5,
+  libsForQt5,
+  docbook-xsl-nons,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vmpk";
+  version = "0.8.8";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-+NjTcszb1KXGynIcCf4IEDvN4f8pgXtR1TksxGR5ZHQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.qttools
+    docbook-xsl-nons
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.drumstick
+    qt5.qtx11extras
+  ];
+
+  postInstall = ''
+    # vmpk drumstickLocales looks here:
+    ln -s ${libsForQt5.drumstick}/share/drumstick $out/share/
+  '';
+
+  meta = with lib; {
+    description = "Virtual MIDI Piano Keyboard";
+    mainProgram = "vmpk";
+    homepage = "http://vmpk.sourceforge.net/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ orivej ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5750b99a5dc1..c7d97ef930df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15617,8 +15617,6 @@ with pkgs;
     onlyLibVLC = true;
   };
 
-  vmpk = libsForQt5.callPackage ../applications/audio/vmpk { };
-
   vmware-horizon-client = callPackage ../applications/networking/remote/vmware-horizon-client { };
 
   vorbis-tools = callPackage ../applications/audio/vorbis-tools {
