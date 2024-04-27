From: "Olivier Le Doeuff" <olivier.ldff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stduuid: migrate to by-name
Date: Sat, 27 Apr 2024 21:45:04 +0000
Message-ID: <307320.patch.4d9be9dc7d38@nixpkgs.nixlore.dev>
In-Reply-To: <307320@nixpkgs.nixlore.dev>
References: <307320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320/commits/4d9be9dc7d38fca1b8174146b457e70fd77a34cf
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stduuid/package.nix           | 32 +++++++++++++++++++
 .../development/libraries/stduuid/default.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/st/stduuid/package.nix
 delete mode 100644 pkgs/development/libraries/stduuid/default.nix

diff --git a/pkgs/by-name/st/stduuid/package.nix b/pkgs/by-name/st/stduuid/package.nix
new file mode 100644
index 000000000000..af9ea3763981
--- /dev/null
+++ b/pkgs/by-name/st/stduuid/package.nix
@@ -0,0 +1,32 @@
+{ stdenv, cmake, fetchFromGitHub, fetchpatch, lib }: let
+  version = "1.2.3";
+in stdenv.mkDerivation {
+  pname = "stduuid";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mariusbancila";
+    repo = "stduuid";
+    rev = "v${version}";
+    hash = "sha256-MhpKv+gH3QxiaQMx5ImiQjDGrbKUFaaoBLj5Voh78vg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  patches = [
+    # stduuid report version 1.0 instead of 1.2.3 for cmake's find_package to properly work
+    # If version is updated one day, this patch will need to be updated
+    (fetchpatch {
+      url = "https://github.com/OlivierLDff/stduuid/commit/b02c70c0a4bef2c82152503e13c9a67d6631b13d.patch";
+      hash = "sha256-tv4rllhngdgjXX35kcM69yXo0DXF/BQ+AUbiC1gJIU8=";
+    })
+  ];
+
+  meta = {
+    description = "A C++17 cross-platform implementation for UUIDs";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.shlevy ];
+    homepage = "https://github.com/mariusbancila/stduuid";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/stduuid/default.nix b/pkgs/development/libraries/stduuid/default.nix
deleted file mode 100644
index af9ea3763981..000000000000
--- a/pkgs/development/libraries/stduuid/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ stdenv, cmake, fetchFromGitHub, fetchpatch, lib }: let
-  version = "1.2.3";
-in stdenv.mkDerivation {
-  pname = "stduuid";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "mariusbancila";
-    repo = "stduuid";
-    rev = "v${version}";
-    hash = "sha256-MhpKv+gH3QxiaQMx5ImiQjDGrbKUFaaoBLj5Voh78vg=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  patches = [
-    # stduuid report version 1.0 instead of 1.2.3 for cmake's find_package to properly work
-    # If version is updated one day, this patch will need to be updated
-    (fetchpatch {
-      url = "https://github.com/OlivierLDff/stduuid/commit/b02c70c0a4bef2c82152503e13c9a67d6631b13d.patch";
-      hash = "sha256-tv4rllhngdgjXX35kcM69yXo0DXF/BQ+AUbiC1gJIU8=";
-    })
-  ];
-
-  meta = {
-    description = "A C++17 cross-platform implementation for UUIDs";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.shlevy ];
-    homepage = "https://github.com/mariusbancila/stduuid";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eaa23105da40..8b5eae0a1f18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24617,8 +24617,6 @@ with pkgs;
 
   stb = callPackage ../development/libraries/stb { };
 
-  stduuid = callPackage ../development/libraries/stduuid { };
-
   steghide = callPackage ../tools/graphics/steghide { };
 
   stegsolve = callPackage ../tools/graphics/stegsolve { };
