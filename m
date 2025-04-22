From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] gpredict: move to by-name
Date: Tue, 22 Apr 2025 07:28:31 +0000
Message-ID: <400758.patch.3f598e7f3368@nixpkgs.nixlore.dev>
In-Reply-To: <400758@nixpkgs.nixlore.dev>
References: <400758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400758/commits/3f598e7f33684ca80c348445949c505139180d9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 539ac842afac3c0041fed41d4f36dbb06a011f58)
---
 .../science/astronomy/gpredict/default.nix    | 80 -------------------
 pkgs/by-name/gp/gpredict/package.nix          | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 80 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/applications/science/astronomy/gpredict/default.nix
 create mode 100644 pkgs/by-name/gp/gpredict/package.nix

diff --git a/pkgs/applications/science/astronomy/gpredict/default.nix b/pkgs/applications/science/astronomy/gpredict/default.nix
deleted file mode 100644
index 11ef07572aed..000000000000
--- a/pkgs/applications/science/astronomy/gpredict/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  intltool,
-  autoreconfHook,
-  gtk3,
-  glib,
-  curl,
-  goocanvas2,
-  gpsd,
-  hamlib,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gpredict";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "csete";
-    repo = "gpredict";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+hgjImfT3nWMBYwde7+KC/hzd84pwQbpoJvaJSNG4E8=";
-  };
-
-  patches = [
-    # Pull upstream fix for -fno-common toolchains:
-    #   https://github.com/csete/gpredict/issues/195
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/csete/gpredict/commit/c565bb3d48777bfe17114b5d01cd81150521f056.patch";
-      sha256 = "1jhy9hpqlachq32bkij60q3dxkgi1kkr80rm29jjxqpmambf406a";
-    })
-    # Updates URLs for TLE files
-    # https://github.com/csete/gpredict/pull/305
-    (fetchpatch {
-      name = "TLE-urls.patch";
-      url = "https://github.com/csete/gpredict/commit/8f60f856921e8ee143cd6e2d34a9183778cb0fbf.patch";
-      hash = "sha256-X/nKrqh5sjxDMLhA9LQek8AsJFqhvK/k8Ep3ug/0rMI=";
-    })
-
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    wrapGAppsHook3
-    autoreconfHook
-  ];
-  buildInputs = [
-    curl
-    glib
-    gtk3
-    goocanvas2
-    gpsd
-    hamlib
-  ];
-
-  meta = {
-    description = "Real time satellite tracking and orbit prediction";
-    mainProgram = "gpredict";
-    longDescription = ''
-      Gpredict is a real time satellite tracking and orbit prediction program
-      written using the GTK widgets. Gpredict is targetted mainly towards ham radio
-      operators but others interested in satellite tracking may find it useful as
-      well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
-      NORAD Keplerian elements.
-    '';
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    homepage = "http://gpredict.oz9aec.net/";
-    maintainers = with lib.maintainers; [
-      markuskowa
-      cmcdragonkai
-    ];
-  };
-})
diff --git a/pkgs/by-name/gp/gpredict/package.nix b/pkgs/by-name/gp/gpredict/package.nix
new file mode 100644
index 000000000000..26480eb9a0d1
--- /dev/null
+++ b/pkgs/by-name/gp/gpredict/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  pkg-config,
+  intltool,
+  autoreconfHook,
+  gtk3,
+  glib,
+  curl,
+  goocanvas2,
+  gpsd,
+  hamlib_4,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpredict";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "csete";
+    repo = "gpredict";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-+hgjImfT3nWMBYwde7+KC/hzd84pwQbpoJvaJSNG4E8=";
+  };
+
+  patches = [
+    # Pull upstream fix for -fno-common toolchains:
+    #   https://github.com/csete/gpredict/issues/195
+    (fetchpatch {
+      name = "fno-common.patch";
+      url = "https://github.com/csete/gpredict/commit/c565bb3d48777bfe17114b5d01cd81150521f056.patch";
+      sha256 = "1jhy9hpqlachq32bkij60q3dxkgi1kkr80rm29jjxqpmambf406a";
+    })
+    # Updates URLs for TLE files
+    # https://github.com/csete/gpredict/pull/305
+    (fetchpatch {
+      name = "TLE-urls.patch";
+      url = "https://github.com/csete/gpredict/commit/8f60f856921e8ee143cd6e2d34a9183778cb0fbf.patch";
+      hash = "sha256-X/nKrqh5sjxDMLhA9LQek8AsJFqhvK/k8Ep3ug/0rMI=";
+    })
+
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    wrapGAppsHook3
+    autoreconfHook
+  ];
+  buildInputs = [
+    curl
+    glib
+    gtk3
+    goocanvas2
+    gpsd
+    hamlib_4
+  ];
+
+  meta = {
+    description = "Real time satellite tracking and orbit prediction";
+    mainProgram = "gpredict";
+    longDescription = ''
+      Gpredict is a real time satellite tracking and orbit prediction program
+      written using the GTK widgets. Gpredict is targetted mainly towards ham radio
+      operators but others interested in satellite tracking may find it useful as
+      well. Gpredict uses the SGP4/SDP4 algorithms, which are compatible with the
+      NORAD Keplerian elements.
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    homepage = "http://gpredict.oz9aec.net/";
+    maintainers = with lib.maintainers; [
+      markuskowa
+      cmcdragonkai
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31225e1f2eb9..34e8775bd601 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4077,10 +4077,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  gpredict = callPackage ../applications/science/astronomy/gpredict {
-    hamlib = hamlib_4;
-  };
-
   gprof2dot = with python3Packages; toPythonApplication gprof2dot;
 
   grails = callPackage ../development/web/grails { jdk = null; };
