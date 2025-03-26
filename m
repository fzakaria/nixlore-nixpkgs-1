From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] libhubbub: move to by-name
Date: Wed, 26 Mar 2025 17:25:12 +0000
Message-ID: <393433.patch.24296f56983f@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/24296f56983f9692a940d8e4a73100e4f6509d83
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libhubbub.nix | 51 -------------------
 pkgs/by-name/li/libhubbub/package.nix         | 51 +++++++++++++++++++
 3 files changed, 52 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libhubbub.nix
 create mode 100644 pkgs/by-name/li/libhubbub/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 7393bde24df2..64a093b8833a 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -30,7 +30,7 @@ lib.makeScope pkgs.newScope (
     buildsystem = pkgs.netsurf-buildsystem;
     libcss = pkgs.libcss;
     libdom = callPackage ./libdom.nix { };
-    libhubbub = callPackage ./libhubbub.nix { };
+    libhubbub = pkgs.libhubbub;
     libnsbmp = callPackage ./libnsbmp.nix { };
     libnsfb = callPackage ./libnsfb.nix { };
     libnsgif = callPackage ./libnsgif.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libhubbub.nix b/pkgs/applications/networking/browsers/netsurf/libhubbub.nix
deleted file mode 100644
index 85a086702a4d..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libhubbub.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gperf,
-  perl,
-  pkg-config,
-  buildsystem,
-  libparserutils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libhubbub";
-  version = "0.3.8";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libhubbub-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-isHm9fPUjAUUHVk5FxlTQpDFnNAp78JJ60/brBAs1aU=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    gperf
-    perl
-    buildsystem
-    libparserutils
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/projects/hubbub/";
-    description = "HTML5 parser library for netsurf browser";
-    longDescription = ''
-      Hubbub is an HTML5 compliant parsing library, written in C. It was
-      developed as part of the NetSurf project and is available for use by other
-      software under the MIT licence.
-
-      The HTML5 specification defines a parsing algorithm, based on the
-      behaviour of mainstream browsers, which provides instructions for how to
-      parse all markup, both valid and invalid. As a result, Hubbub parses web
-      content well.
-    '';
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libhubbub/package.nix b/pkgs/by-name/li/libhubbub/package.nix
new file mode 100644
index 000000000000..1604a5526074
--- /dev/null
+++ b/pkgs/by-name/li/libhubbub/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gperf,
+  perl,
+  pkg-config,
+  netsurf-buildsystem,
+  libparserutils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libhubbub";
+  version = "0.3.8";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libhubbub-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-isHm9fPUjAUUHVk5FxlTQpDFnNAp78JJ60/brBAs1aU=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    gperf
+    perl
+    netsurf-buildsystem
+    libparserutils
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/projects/hubbub/";
+    description = "HTML5 parser library for netsurf browser";
+    longDescription = ''
+      Hubbub is an HTML5 compliant parsing library, written in C. It was
+      developed as part of the NetSurf project and is available for use by other
+      software under the MIT licence.
+
+      The HTML5 specification defines a parsing algorithm, based on the
+      behaviour of mainstream browsers, which provides instructions for how to
+      parse all markup, both valid and invalid. As a result, Hubbub parses web
+      content well.
+    '';
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
