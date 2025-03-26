From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] libnsfb: move to by-name
Date: Wed, 26 Mar 2025 17:25:15 +0000
Message-ID: <393433.patch.c5fe62044e05@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/c5fe62044e05b64cd3a9428eeb651a373a0ce5f9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/libnsfb.nix   | 39 ----------------
 pkgs/by-name/li/libnsfb/package.nix           | 45 +++++++++++++++++++
 3 files changed, 46 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/libnsfb.nix
 create mode 100644 pkgs/by-name/li/libnsfb/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 53ea8a218d9f..111a63905d11 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -32,7 +32,7 @@ lib.makeScope pkgs.newScope (
     libdom = pkgs.libdom;
     libhubbub = pkgs.libhubbub;
     libnsbmp = pkgs.libnsbmp;
-    libnsfb = callPackage ./libnsfb.nix { };
+    libnsfb = pkgs.libnsfb;
     libnsgif = callPackage ./libnsgif.nix { };
     libnslog = callPackage ./libnslog.nix { };
     libnspsl = callPackage ./libnspsl.nix { };
diff --git a/pkgs/applications/networking/browsers/netsurf/libnsfb.nix b/pkgs/applications/networking/browsers/netsurf/libnsfb.nix
deleted file mode 100644
index 7faf219e855b..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/libnsfb.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  SDL,
-  pkg-config,
-  buildsystem,
-  uilib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-libnsfb";
-  version = "0.2.2";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/libnsfb-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-vkRso+tU35A/LamDEdEH11dM0R9awHE+YZFW1NGeo5o=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    SDL
-    buildsystem
-  ];
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "NSSHARED=${buildsystem}/share/netsurf-buildsystem"
-    "TARGET=${uilib}"
-  ];
-
-  meta = {
-    homepage = "https://www.netsurf-browser.org/projects/libnsfb/";
-    description = "Netsurf framebuffer abstraction library";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/li/libnsfb/package.nix b/pkgs/by-name/li/libnsfb/package.nix
new file mode 100644
index 000000000000..5391188efb4b
--- /dev/null
+++ b/pkgs/by-name/li/libnsfb/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  SDL,
+  pkg-config,
+  netsurf-buildsystem,
+  uilib ? "gtk3",
+}:
+
+assert lib.assertOneOf "uilib" uilib [
+  "framebuffer"
+  "gtk2"
+  "gtk3"
+];
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libnsfb";
+  version = "0.2.2";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/libnsfb-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-vkRso+tU35A/LamDEdEH11dM0R9awHE+YZFW1NGeo5o=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    SDL
+    netsurf-buildsystem
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "NSSHARED=${netsurf-buildsystem}/share/netsurf-buildsystem"
+    "TARGET=${uilib}"
+  ];
+
+  meta = {
+    homepage = "https://www.netsurf-browser.org/projects/libnsfb/";
+    description = "Netsurf framebuffer abstraction library";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
