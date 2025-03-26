From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] libnspsl: move to by-name
Date: Wed, 26 Mar 2025 17:25:18 +0000
Message-ID: <393433.patch.da5860d2b6c2@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/da5860d2b6c26d081e7610975f0940b9224d3ad3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libnspsl.nix  | 33 -------------------
 pkgs/by-name/li/libnspsl/package.nix          | 33 +++++++++++++++++++
 3 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libnspsl.nix
 create mode 100644 pkgs/by-name/li/libnspsl/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 007bf905742a..bd5fe45dfba2 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -35,7 +35,7 @@ lib.makeScope pkgs.newScope (
     libnsfb = pkgs.libnsfb;
     libnsgif = pkgs.libnsgif;
     libnslog = pkgs.libnslog;
-    libnspsl = callPackage ./libnspsl.nix { };
+    libnspsl = pkgs.libnspsl;
     libnsutils = callPackage ./libnsutils.nix { };
     libparserutils = pkgs.libparserutils;
     libsvgtiny = callPackage ./libsvgtiny.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libnspsl.nix b/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
deleted file mode 100644
index 3b07876961fa..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libnspsl.nix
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
-  pname = "netsurf-libnspsl";
-  version = "0.1.6";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnspsl-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-08WCBct40xC/gcpVNHotCYcZzsrHBGvDZ5g7E4tFAgs=";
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
-    description = "NetSurf Public Suffix List - Handling library";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libnspsl/package.nix b/pkgs/by-name/li/libnspsl/package.nix
new file mode 100644
index 000000000000..a8df91f2bb6f
--- /dev/null
+++ b/pkgs/by-name/li/libnspsl/package.nix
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
+  pname = "libnspsl";
+  version = "0.1.6";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libnspsl-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-08WCBct40xC/gcpVNHotCYcZzsrHBGvDZ5g7E4tFAgs=";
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
+    description = "NetSurf Public Suffix List - Handling library";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
