From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] libutf8proc: move to by-name
Date: Wed, 26 Mar 2025 17:25:21 +0000
Message-ID: <393433.patch.9bc2f708ae92@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/9bc2f708ae92bcf6f82b6226eb0bf5dfb28b69b7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../browsers/netsurf/libutf8proc.nix          | 33 -------------------
 pkgs/by-name/li/libutf8proc/package.nix       | 33 +++++++++++++++++++
 3 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
 create mode 100644 pkgs/by-name/li/libutf8proc/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index fc9052798257..7b849850473d 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -39,7 +39,7 @@ lib.makeScope pkgs.newScope (
     libnsutils = pkgs.libnsutils;
     libparserutils = pkgs.libparserutils;
     libsvgtiny = pkgs.libsvgtiny;
-    libutf8proc = callPackage ./libutf8proc.nix { };
+    libutf8proc = pkgs.libutf8proc;
     libwapcaplet = pkgs.libwapcaplet;
     nsgenbind = callPackage ./nsgenbind.nix { };
   }
diff --git a/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix b/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
deleted file mode 100644
index 9740911160f3..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libutf8proc.nix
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
-  pname = "netsurf-libutf8proc";
-  version = "2.4.0-1";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libutf8proc-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-AasdaYnBx3VQkNskw/ZOSflcVgrknCa+xRQrrGgCxHI=";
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
-    description = "UTF8 Processing library for netsurf browser";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libutf8proc/package.nix b/pkgs/by-name/li/libutf8proc/package.nix
new file mode 100644
index 000000000000..fec396e5af27
--- /dev/null
+++ b/pkgs/by-name/li/libutf8proc/package.nix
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
+  pname = "libutf8proc";
+  version = "2.4.0-1";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libutf8proc-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-AasdaYnBx3VQkNskw/ZOSflcVgrknCa+xRQrrGgCxHI=";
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
+    description = "UTF8 Processing library for netsurf browser";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
