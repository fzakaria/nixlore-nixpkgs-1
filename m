From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] libdom: move to by-name
Date: Wed, 26 Mar 2025 17:25:13 +0000
Message-ID: <393433.patch.398e1eec0785@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/398e1eec0785b1769b1ed17c47bba160317d6434
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libdom.nix    | 61 -------------------
 pkgs/by-name/li/libdom/package.nix            | 61 +++++++++++++++++++
 3 files changed, 62 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libdom.nix
 create mode 100644 pkgs/by-name/li/libdom/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 64a093b8833a..1ad0cf08a2a6 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -29,7 +29,7 @@ lib.makeScope pkgs.newScope (
 
     buildsystem = pkgs.netsurf-buildsystem;
     libcss = pkgs.libcss;
-    libdom = callPackage ./libdom.nix { };
+    libdom = pkgs.libdom;
     libhubbub = pkgs.libhubbub;
     libnsbmp = callPackage ./libnsbmp.nix { };
     libnsfb = callPackage ./libnsfb.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libdom.nix b/pkgs/applications/networking/browsers/netsurf/libdom.nix
deleted file mode 100644
index 43ac93f7c9db..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libdom.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  expat,
-  pkg-config,
-  buildsystem,
-  libparserutils,
-  libwapcaplet,
-  libhubbub,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libdom";
-  version = "0.4.2";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libdom-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-0F5FrxZUcBTCsKOuzzZw+hPUGfUFs/X8esihSR/DDzw=";
-  };
-
-  patches = [
-    # fixes libdom build on gcc 14 due to calloc-transposed-args warning
-    # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args.patch";
-      url = "https://source.netsurf-browser.org/libdom.git/patch/?id=2687282d56dfef19e26e9639a5c0cd81de957e22";
-      hash = "sha256-1uAdLM9foplCVu8IQlMMlXh6OWHs5eUgsKp+0ZqM9yM=";
-    })
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    expat
-    buildsystem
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
-    homepage = "https://www.netsurf-browser.org/projects/libdom/";
-    description = "Document Object Model library for netsurf browser";
-    longDescription = ''
-      LibDOM is an implementation of the W3C DOM, written in C. It is currently
-      in development for use with NetSurf and is intended to be suitable for use
-      in other projects under a more permissive license.
-    '';
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libdom/package.nix b/pkgs/by-name/li/libdom/package.nix
new file mode 100644
index 000000000000..810d78006652
--- /dev/null
+++ b/pkgs/by-name/li/libdom/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  expat,
+  pkg-config,
+  netsurf-buildsystem,
+  libparserutils,
+  libwapcaplet,
+  libhubbub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdom";
+  version = "0.4.2";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libdom-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-0F5FrxZUcBTCsKOuzzZw+hPUGfUFs/X8esihSR/DDzw=";
+  };
+
+  patches = [
+    # fixes libdom build on gcc 14 due to calloc-transposed-args warning
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args.patch";
+      url = "https://source.netsurf-browser.org/libdom.git/patch/?id=2687282d56dfef19e26e9639a5c0cd81de957e22";
+      hash = "sha256-1uAdLM9foplCVu8IQlMMlXh6OWHs5eUgsKp+0ZqM9yM=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    expat
+    netsurf-buildsystem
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
+    homepage = "https://www.netsurf-browser.org/projects/libdom/";
+    description = "Document Object Model library for netsurf browser";
+    longDescription = ''
+      LibDOM is an implementation of the W3C DOM, written in C. It is currently
+      in development for use with NetSurf and is intended to be suitable for use
+      in other projects under a more permissive license.
+    '';
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
