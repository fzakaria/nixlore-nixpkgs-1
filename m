From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] libnslog: move to by-name
Date: Wed, 26 Mar 2025 17:25:17 +0000
Message-ID: <393433.patch.8d08e7a079de@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/8d08e7a079def6207ad28f409024d28938661384
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libnslog.nix  | 39 -------------------
 pkgs/by-name/li/libnslog/package.nix          | 39 +++++++++++++++++++
 3 files changed, 40 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libnslog.nix
 create mode 100644 pkgs/by-name/li/libnslog/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index d5b3598dc4ca..007bf905742a 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -34,7 +34,7 @@ lib.makeScope pkgs.newScope (
     libnsbmp = pkgs.libnsbmp;
     libnsfb = pkgs.libnsfb;
     libnsgif = pkgs.libnsgif;
-    libnslog = callPackage ./libnslog.nix { };
+    libnslog = pkgs.libnslog;
     libnspsl = callPackage ./libnspsl.nix { };
     libnsutils = callPackage ./libnsutils.nix { };
     libparserutils = pkgs.libparserutils;
diff --git a/pkgs/applications/networking/browsers/netsurf/libnslog.nix b/pkgs/applications/networking/browsers/netsurf/libnslog.nix
deleted file mode 100644
index c7cff75ecd06..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libnslog.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bison,
-  flex,
-  pkg-config,
-  buildsystem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libnslog";
-  version = "0.1.3";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnslog-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-/JjcqdfvpnCWRwpdlsAjFG4lv97AjA23RmHHtNsEU9A=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    flex
-    pkg-config
-  ];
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
-    description = "NetSurf Parametric Logging Library";
-    license = lib.licenses.isc;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libnslog/package.nix b/pkgs/by-name/li/libnslog/package.nix
new file mode 100644
index 000000000000..4d7033da541b
--- /dev/null
+++ b/pkgs/by-name/li/libnslog/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bison,
+  flex,
+  pkg-config,
+  netsurf-buildsystem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libnslog";
+  version = "0.1.3";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libnslog-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-/JjcqdfvpnCWRwpdlsAjFG4lv97AjA23RmHHtNsEU9A=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
+    pkg-config
+  ];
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
+    description = "NetSurf Parametric Logging Library";
+    license = lib.licenses.isc;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
