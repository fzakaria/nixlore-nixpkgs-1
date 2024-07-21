From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-glib: fix build
Date: Sun, 21 Jul 2024 19:19:29 +0000
Message-ID: <328966.patch.2322737ebc6b@nixpkgs.nixlore.dev>
In-Reply-To: <328966@nixpkgs.nixlore.dev>
References: <328966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328966/commits/2322737ebc6bebf7860e907f7f58d19dbd579a2a
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to by-name
- remove nested with
- order by alphabetical order items
---
 pkgs/by-name/ar/arrow-glib/package.nix        | 39 +++++++++++++++++++
 .../libraries/arrow-glib/default.nix          | 34 ----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ar/arrow-glib/package.nix
 delete mode 100644 pkgs/development/libraries/arrow-glib/default.nix

diff --git a/pkgs/by-name/ar/arrow-glib/package.nix b/pkgs/by-name/ar/arrow-glib/package.nix
new file mode 100644
index 000000000000..ce9220508bb8
--- /dev/null
+++ b/pkgs/by-name/ar/arrow-glib/package.nix
@@ -0,0 +1,39 @@
+{
+  arrow-cpp,
+  glib,
+  gobject-introspection,
+  lib,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "arrow-glib";
+  inherit (arrow-cpp) src version;
+  sourceRoot = "source/c_glib";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    arrow-cpp
+    glib
+  ];
+
+  meta = {
+    inherit (arrow-cpp.meta) license platforms;
+    description = "GLib bindings for Apache Arrow";
+    homepage = "https://arrow.apache.org/docs/c_glib/";
+    maintainers = with lib.maintainers; [ amarshall ];
+  };
+}
diff --git a/pkgs/development/libraries/arrow-glib/default.nix b/pkgs/development/libraries/arrow-glib/default.nix
deleted file mode 100644
index cce59dc026e9..000000000000
--- a/pkgs/development/libraries/arrow-glib/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv
-, arrow-cpp
-, glib
-, gobject-introspection
-, lib
-, meson
-, ninja
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "arrow-glib";
-  inherit (arrow-cpp) src version;
-  sourceRoot = "apache-arrow-${version}/c_glib";
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    arrow-cpp
-    glib
-  ];
-
-  meta = with lib; {
-    inherit (arrow-cpp.meta) license platforms;
-    description = "GLib bindings for Apache Arrow";
-    homepage = "https://arrow.apache.org/docs/c_glib/";
-    maintainers = with maintainers; [ amarshall ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cad427f99100..f9a237bde950 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19772,8 +19772,6 @@ with pkgs;
     cudaPackages = cudaPackages_12;
   };
 
-  arrow-glib = callPackage ../development/libraries/arrow-glib { };
-
   arsenal = callPackage ../tools/security/arsenal { };
 
   assimp = callPackage ../development/libraries/assimp { };
