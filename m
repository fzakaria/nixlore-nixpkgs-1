From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] libnsbmp: move to by-name
Date: Wed, 26 Mar 2025 17:25:14 +0000
Message-ID: <393433.patch.41c1934d0493@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/41c1934d04936687ec1bc89d3f9e110e0b316c4c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libnsbmp.nix  | 33 -------------------
 pkgs/by-name/li/libnsbmp/package.nix          | 33 +++++++++++++++++++
 3 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
 create mode 100644 pkgs/by-name/li/libnsbmp/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 1ad0cf08a2a6..53ea8a218d9f 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -31,7 +31,7 @@ lib.makeScope pkgs.newScope (
     libcss = pkgs.libcss;
     libdom = pkgs.libdom;
     libhubbub = pkgs.libhubbub;
-    libnsbmp = callPackage ./libnsbmp.nix { };
+    libnsbmp = pkgs.libnsbmp;
     libnsfb = callPackage ./libnsfb.nix { };
     libnsgif = callPackage ./libnsgif.nix { };
     libnslog = callPackage ./libnslog.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix b/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
deleted file mode 100644
index 59c37ef3869e..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libnsbmp.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  buildsystem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libnsbmp";
-  version = "0.1.7";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsbmp-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VAenaCoSK6qqWhW1BSkOLTffVME8Xt70sJ0SyGLYIpM=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ buildsystem ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/";
-    description = "BMP Decoder for netsurf browser";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libnsbmp/package.nix b/pkgs/by-name/li/libnsbmp/package.nix
new file mode 100644
index 000000000000..1a46db3b4872
--- /dev/null
+++ b/pkgs/by-name/li/libnsbmp/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  netsurf-buildsystem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libnsbmp";
+  version = "0.1.7";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libnsbmp-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-VAenaCoSK6qqWhW1BSkOLTffVME8Xt70sJ0SyGLYIpM=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ netsurf-buildsystem ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/";
+    description = "BMP Decoder for netsurf browser";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
