From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nsgenbind: move to by-name
Date: Wed, 26 Mar 2025 17:25:22 +0000
Message-ID: <393433.patch.279c298cbb0e@nixpkgs.nixlore.dev>
In-Reply-To: <393433@nixpkgs.nixlore.dev>
References: <393433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393433/commits/279c298cbb0e5488ab2864e743bc2c0c455501c1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/default.nix   |  2 +-
 .../networking/browsers/netsurf/nsgenbind.nix | 38 -------------------
 pkgs/by-name/ns/nsgenbind/package.nix         | 38 +++++++++++++++++++
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
 create mode 100644 pkgs/by-name/ns/nsgenbind/package.nix

diff --git a/pkgs/applications/networking/browsers/netsurf/default.nix b/pkgs/applications/networking/browsers/netsurf/default.nix
index 7b849850473d..ef17632feb0c 100644
--- a/pkgs/applications/networking/browsers/netsurf/default.nix
+++ b/pkgs/applications/networking/browsers/netsurf/default.nix
@@ -41,6 +41,6 @@ lib.makeScope pkgs.newScope (
     libsvgtiny = pkgs.libsvgtiny;
     libutf8proc = pkgs.libutf8proc;
     libwapcaplet = pkgs.libwapcaplet;
-    nsgenbind = callPackage ./nsgenbind.nix { };
+    nsgenbind = pkgs.nsgenbind;
   }
 )
diff --git a/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix b/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
deleted file mode 100644
index efd68a30571f..000000000000
--- a/pkgs/applications/networking/browsers/netsurf/nsgenbind.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bison,
-  flex,
-  buildsystem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "netsurf-nsgenbind";
-  version = "0.8";
-
-  src = fetchurl {
-    url = "http://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-TY1TrQAK2nEncjZeanPrj8XOl1hK+chlrFsmohh/HLM=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    flex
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
-    description = "Generator for JavaScript bindings for netsurf browser";
-    mainProgram = "nsgenbind";
-    license = lib.licenses.mit;
-    inherit (buildsystem.meta) maintainers platforms;
-  };
-})
diff --git a/pkgs/by-name/ns/nsgenbind/package.nix b/pkgs/by-name/ns/nsgenbind/package.nix
new file mode 100644
index 000000000000..572228dba46a
--- /dev/null
+++ b/pkgs/by-name/ns/nsgenbind/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bison,
+  flex,
+  netsurf-buildsystem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nsgenbind";
+  version = "0.8";
+
+  src = fetchurl {
+    url = "http://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-TY1TrQAK2nEncjZeanPrj8XOl1hK+chlrFsmohh/HLM=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    flex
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
+    description = "Generator for JavaScript bindings for netsurf browser";
+    mainProgram = "nsgenbind";
+    license = lib.licenses.mit;
+    inherit (netsurf-buildsystem.meta) maintainers platforms;
+  };
+})
