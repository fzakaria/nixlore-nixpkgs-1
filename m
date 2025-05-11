From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calf: move to by-name
Date: Sun, 11 May 2025 00:44:01 +0000
Message-ID: <406022.patch.da59ad3311ba@nixpkgs.nixlore.dev>
In-Reply-To: <406022@nixpkgs.nixlore.dev>
References: <406022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406022/commits/da59ad3311bace9546822a4c76ef19b30ec5b527
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/calf/default.nix | 62 ------------------------
 pkgs/by-name/ca/calf/package.nix         | 62 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  4 --
 3 files changed, 62 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/audio/calf/default.nix
 create mode 100644 pkgs/by-name/ca/calf/package.nix

diff --git a/pkgs/applications/audio/calf/default.nix b/pkgs/applications/audio/calf/default.nix
deleted file mode 100644
index 8e42515a0320..000000000000
--- a/pkgs/applications/audio/calf/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  stdenv,
-  cairo,
-  expat,
-  fftwSinglePrec,
-  fluidsynth,
-  glib,
-  gtk2,
-  libjack2,
-  ladspaH,
-  libglade,
-  lv2,
-  pkg-config,
-  fetchFromGitHub,
-  cmake,
-}:
-stdenv.mkDerivation rec {
-  pname = "calf";
-  version = "0.90.6";
-
-  src = fetchFromGitHub {
-    owner = "calf-studio-gear";
-    repo = "calf";
-    tag = version;
-    hash = "sha256-rcMuQFig6BrnyGFyvYaAHmOvabEHGl+1lMNfffLHn1w=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    cairo
-    expat
-    fftwSinglePrec
-    fluidsynth
-    glib
-    gtk2
-    libjack2
-    ladspaH
-    libglade
-    lv2
-  ];
-
-  meta = {
-    homepage = "https://calf-studio-gear.org";
-    description = "Set of high quality open source audio plugins for musicians";
-    license = lib.licenses.lgpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-    mainProgram = "calfjackhost";
-  };
-}
diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
new file mode 100644
index 000000000000..34edfdc3b7bb
--- /dev/null
+++ b/pkgs/by-name/ca/calf/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  cairo,
+  expat,
+  fftwSinglePrec,
+  fluidsynth,
+  glib,
+  gtk2,
+  libjack2,
+  ladspaH,
+  gnome2,
+  lv2,
+  pkg-config,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation rec {
+  pname = "calf";
+  version = "0.90.6";
+
+  src = fetchFromGitHub {
+    owner = "calf-studio-gear";
+    repo = "calf";
+    tag = version;
+    hash = "sha256-rcMuQFig6BrnyGFyvYaAHmOvabEHGl+1lMNfffLHn1w=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    cairo
+    expat
+    fftwSinglePrec
+    fluidsynth
+    glib
+    gtk2
+    libjack2
+    ladspaH
+    gnome2.libglade
+    lv2
+  ];
+
+  meta = {
+    homepage = "https://calf-studio-gear.org";
+    description = "Set of high quality open source audio plugins for musicians";
+    license = lib.licenses.lgpl2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+    mainProgram = "calfjackhost";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad1bacc7f5e4..0835acc3b50e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12047,10 +12047,6 @@ with pkgs;
 
   breezy = with python3Packages; toPythonApplication breezy;
 
-  calf = callPackage ../applications/audio/calf {
-    inherit (gnome2) libglade;
-  };
-
   calcmysky = qt6Packages.callPackage ../applications/science/astronomy/calcmysky { };
 
   calibre = callPackage ../by-name/ca/calibre/package.nix {
