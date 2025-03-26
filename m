From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] libnsutils: move to by-name
Date: Wed, 26 Mar 2025 17:25:19 +0000
Message-ID: <393433.patch.7a2468106094@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/7a24681060945dff04373c0dd36b20af5f113111
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../browsers/netsurf/libnsutils.nix           | 33 -------------------
 pkgs/by-name/li/libnsutils/package.nix        | 33 +++++++++++++++++++
 3 files changed, 34 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libnsutils.nix
 create mode 100644 pkgs/by-name/li/libnsutils/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index bd5fe45dfba2..b9d343e081c2 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -36,7 +36,7 @@ lib.makeScope pkgs.newScope (
     libnsgif = pkgs.libnsgif;
     libnslog = pkgs.libnslog;
     libnspsl = pkgs.libnspsl;
-    libnsutils = callPackage ./libnsutils.nix { };
+    libnsutils = pkgs.libnsutils;
     libparserutils = pkgs.libparserutils;
     libsvgtiny = callPackage ./libsvgtiny.nix { };
     libutf8proc = callPackage ./libutf8proc.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsutils.nix b/pkgs/applications/networking/browsers/netsurf/libnsutils.nix
deleted file mode 100644
index d72cbc6eec27..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libnsutils.nix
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
-  pname = "netsurf-libnsutils";
-  version = "0.1.1";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsutils-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-VpS0Um5FjtAAQTzmAnWJy+EKJXp+zwZaAUIdxymd6pI=";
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
-    description = "Generalised utility library for netsurf browser";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libnsutils/package.nix b/pkgs/by-name/li/libnsutils/package.nix
new file mode 100644
index 000000000000..50f774db9528
--- /dev/null
+++ b/pkgs/by-name/li/libnsutils/package.nix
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
+  pname = "libnsutils";
+  version = "0.1.1";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libnsutils-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-VpS0Um5FjtAAQTzmAnWJy+EKJXp+zwZaAUIdxymd6pI=";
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
+    description = "Generalised utility library for netsurf browser";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
