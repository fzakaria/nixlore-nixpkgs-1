From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] libcss: move to by-name
Date: Wed, 26 Mar 2025 17:25:11 +0000
Message-ID: <393433.patch.04a49fa416ba@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/04a49fa416bae75f5bc2d5de43bf19c542319729
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libcss.nix    | 72 -------------------
 pkgs/by-name/li/libcss/package.nix            | 72 +++++++++++++++++++
 3 files changed, 73 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libcss.nix
 create mode 100644 pkgs/by-name/li/libcss/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 181329ca59b7..7393bde24df2 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -28,7 +28,7 @@ lib.makeScope pkgs.newScope (
     browser = callPackage ./browser.nix { };
 
     buildsystem = pkgs.netsurf-buildsystem;
-    libcss = callPackage ./libcss.nix { };
+    libcss = pkgs.libcss;
     libdom = callPackage ./libdom.nix { };
     libhubbub = callPackage ./libhubbub.nix { };
     libnsbmp = callPackage ./libnsbmp.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libcss.nix b/pkgs/applications/networking/browsers/netsurf/libcss.nix
deleted file mode 100644
index df87bdfea90d..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libcss.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  perl,
-  pkg-config,
-  buildsystem,
-  libparserutils,
-  libwapcaplet,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libcss";
-  version = "0.9.2";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libcss-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-LfIVu+w01R1gwaBLAbLfTV0Y9RDx86evS4DN21ZxFU4=";
-  };
-
-  patches = [
-    # select: computed: Squash -Wcalloc-transposed-args (gcc-14)
-    # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args-computed.patch";
-      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=0541e18b442d2f46abc0f0b09e0db950e1b657e5";
-      hash = "sha256-6nrT1S1E+jU6UDr3BZo9GH8jcSiIwTNLnmI1rthhhws=";
-    })
-    # select: select: Squash -Wcalloc-transposed-args (gcc-14)
-    # remove on next release
-    (fetchpatch {
-      name = "fix-calloc-transposed-args-select.patch";
-      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=8619d09102d6cc34d63fe87195c548852fc93bf4";
-      hash = "sha256-Clkhw/n/+NQR/T8Gi+2Lc1Neq5dWsNKM8RqieYuTnzQ=";
-    })
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    perl
-    buildsystem
-    libparserutils
-    libwapcaplet
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=implicit-fallthrough"
-    "-Wno-error=${if stdenv.cc.isGNU then "maybe-uninitialized" else "uninitialized"}"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/projects/libcss/";
-    description = "Cascading Style Sheets library for netsurf browser";
-    longDescription = ''
-      LibCSS is a CSS parser and selection engine. It aims to parse the forward
-      compatible CSS grammar. It was developed as part of the NetSurf project
-      and is available for use by other software, under a more permissive
-      license.
-    '';
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libcss/package.nix b/pkgs/by-name/li/libcss/package.nix
new file mode 100644
index 000000000000..30f8eb48e262
--- /dev/null
+++ b/pkgs/by-name/li/libcss/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  perl,
+  pkg-config,
+  netsurf-buildsystem,
+  libparserutils,
+  libwapcaplet,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libcss";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libcss-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-LfIVu+w01R1gwaBLAbLfTV0Y9RDx86evS4DN21ZxFU4=";
+  };
+
+  patches = [
+    # select: computed: Squash -Wcalloc-transposed-args (gcc-14)
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args-computed.patch";
+      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=0541e18b442d2f46abc0f0b09e0db950e1b657e5";
+      hash = "sha256-6nrT1S1E+jU6UDr3BZo9GH8jcSiIwTNLnmI1rthhhws=";
+    })
+    # select: select: Squash -Wcalloc-transposed-args (gcc-14)
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args-select.patch";
+      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=8619d09102d6cc34d63fe87195c548852fc93bf4";
+      hash = "sha256-Clkhw/n/+NQR/T8Gi+2Lc1Neq5dWsNKM8RqieYuTnzQ=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    perl
+    netsurf-buildsystem
+    libparserutils
+    libwapcaplet
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=implicit-fallthrough"
+    "-Wno-error=${if stdenv.cc.isGNU then "maybe-uninitialized" else "uninitialized"}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/projects/libcss/";
+    description = "Cascading Style Sheets library for netsurf browser";
+    longDescription = ''
+      LibCSS is a CSS parser and selection engine. It aims to parse the forward
+      compatible CSS grammar. It was developed as part of the NetSurf project
+      and is available for use by other software, under a more permissive
+      license.
+    '';
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
