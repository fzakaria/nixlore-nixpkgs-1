From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] libsvgtiny: move to by-name
Date: Wed, 26 Mar 2025 17:25:20 +0000
Message-ID: <393433.patch.792039a935ed@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/792039a935ed02d5cc2f4415c57186d162086d36
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../browsers/netsurf/libsvgtiny.nix           | 60 -------------------
 pkgs/by-name/li/libsvgtiny/package.nix        | 60 +++++++++++++++++++
 3 files changed, 61 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
 create mode 100644 pkgs/by-name/li/libsvgtiny/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index b9d343e081c2..fc9052798257 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -38,7 +38,7 @@ lib.makeScope pkgs.newScope (
     libnspsl = pkgs.libnspsl;
     libnsutils = pkgs.libnsutils;
     libparserutils = pkgs.libparserutils;
-    libsvgtiny = callPackage ./libsvgtiny.nix { };
+    libsvgtiny = pkgs.libsvgtiny;
     libutf8proc = callPackage ./libutf8proc.nix { };
     libwapcaplet = pkgs.libwapcaplet;
     nsgenbind = callPackage ./nsgenbind.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix b/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
deleted file mode 100644
index 7afe97c3bf9a..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libsvgtiny.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  gperf,
-  pkg-config,
-  buildsystem,
-  libdom,
-  libhubbub,
-  libparserutils,
-  libwapcaplet,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libsvgtiny";
-  version = "0.1.8";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libsvgtiny-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-w1cifwLoP7KnaxK5ARkaCCIp2x8Ac2Lo8xx1RRDCoBw=";
-  };
-
-  patches = [
-    # fixes libdom build on gcc 14 due to calloc-transposed-args warning
-    # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args.patch";
-      url = "https://source.netsurf-browser.org/libsvgtiny.git/patch/?id=9d14633496ae504557c95d124b97a71147635f04";
-      hash = "sha256-IRWWjyFXd+lWci/bKR9uPDKbP3ttK6zNB6Cy5bv4huc=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    gperf
-    pkg-config
-  ];
-
-  buildInputs = [
-    buildsystem
-    libdom
-    libhubbub
-    libparserutils
-    libwapcaplet
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/projects/libsvgtiny/";
-    description = "NetSurf SVG decoder";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libsvgtiny/package.nix b/pkgs/by-name/li/libsvgtiny/package.nix
new file mode 100644
index 000000000000..ae64b32be848
--- /dev/null
+++ b/pkgs/by-name/li/libsvgtiny/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  gperf,
+  pkg-config,
+  netsurf-buildsystem,
+  libdom,
+  libhubbub,
+  libparserutils,
+  libwapcaplet,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsvgtiny";
+  version = "0.1.8";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libsvgtiny-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-w1cifwLoP7KnaxK5ARkaCCIp2x8Ac2Lo8xx1RRDCoBw=";
+  };
+
+  patches = [
+    # fixes libdom build on gcc 14 due to calloc-transposed-args warning
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args.patch";
+      url = "https://source.netsurf-browser.org/libsvgtiny.git/patch/?id=9d14633496ae504557c95d124b97a71147635f04";
+      hash = "sha256-IRWWjyFXd+lWci/bKR9uPDKbP3ttK6zNB6Cy5bv4huc=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    gperf
+    pkg-config
+  ];
+
+  buildInputs = [
+    netsurf-buildsystem
+    libdom
+    libhubbub
+    libparserutils
+    libwapcaplet
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/projects/libsvgtiny/";
+    description = "NetSurf SVG decoder";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
