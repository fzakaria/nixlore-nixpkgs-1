From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] libparserutils: move to by-name
Date: Wed, 26 Mar 2025 17:25:09 +0000
Message-ID: <393433.patch.caba7ceefbeb@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/caba7ceefbebddf4edd40e81cde8aca87c194580
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../browsers/netsurf/libparserutils.nix       | 38 -------------------
 pkgs/by-name/li/libparserutils/package.nix    | 38 +++++++++++++++++++
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libparserutils.nix
 create mode 100644 pkgs/by-name/li/libparserutils/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 845a115e739c..8a0e9ae7ac8c 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -37,7 +37,7 @@ lib.makeScope pkgs.newScope (
     libnslog = callPackage ./libnslog.nix { };
     libnspsl = callPackage ./libnspsl.nix { };
     libnsutils = callPackage ./libnsutils.nix { };
-    libparserutils = callPackage ./libparserutils.nix { };
+    libparserutils = pkgs.libparserutils;
     libsvgtiny = callPackage ./libsvgtiny.nix { };
     libutf8proc = callPackage ./libutf8proc.nix { };
     libwapcaplet = callPackage ./libwapcaplet.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix b/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
deleted file mode 100644
index 9541103975a6..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libparserutils.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  buildsystem,
-  libiconv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libparserutils";
-  version = "0.2.5";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libparserutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-MX7VxxjxeSe1chl0uuXeMsP9bQVdsTGtMbQxKgMu0Tk=";
-  };
-
-  buildInputs = [
-    perl
-    buildsystem
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/projects/libparserutils/";
-    description = "Parser building library for netsurf browser";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libparserutils/package.nix b/pkgs/by-name/li/libparserutils/package.nix
new file mode 100644
index 000000000000..4edb37142619
--- /dev/null
+++ b/pkgs/by-name/li/libparserutils/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  netsurf-buildsystem,
+  libiconv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libparserutils";
+  version = "0.2.5";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libparserutils-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-MX7VxxjxeSe1chl0uuXeMsP9bQVdsTGtMbQxKgMu0Tk=";
+  };
+
+  buildInputs = [
+    perl
+    netsurf-buildsystem
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/projects/libparserutils/";
+    description = "Parser building library for netsurf browser";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
