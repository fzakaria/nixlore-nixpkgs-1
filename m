From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] csfml: move to by-name
Date: Thu, 16 May 2024 09:02:59 +0000
Message-ID: <312161.patch.5a41764d25e6@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/5a41764d25e6a0c8b6f9882021fdc02ef6cc434d
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move to byname
---
 pkgs/by-name/cs/csfml/package.nix            | 39 ++++++++++++++++++++
 pkgs/development/libraries/csfml/default.nix | 39 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/cs/csfml/package.nix
 delete mode 100644 pkgs/development/libraries/csfml/default.nix

diff --git a/pkgs/by-name/cs/csfml/package.nix b/pkgs/by-name/cs/csfml/package.nix
new file mode 100644
index 000000000000..c0952eec2a35
--- /dev/null
+++ b/pkgs/by-name/cs/csfml/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  sfml,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "csfml";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "SFML";
+    repo = "CSFML";
+    rev = finalAttrs.version;
+    hash = "sha256-wwDHuyh4zMi0XCjIK7dUWiscPA+r8zLEvomuul6nlyQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ sfml ];
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
+    "-DCSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
+  ];
+
+  meta = {
+    homepage = "https://www.sfml-dev.org/";
+    description = "Simple and fast multimedia library";
+    longDescription = ''
+      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
+      It provides access to windowing, graphics, audio and network.
+      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
+    '';
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ jpdoyle ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
deleted file mode 100644
index c0952eec2a35..000000000000
--- a/pkgs/development/libraries/csfml/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  sfml,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "csfml";
-  version = "2.6.0";
-
-  src = fetchFromGitHub {
-    owner = "SFML";
-    repo = "CSFML";
-    rev = finalAttrs.version;
-    hash = "sha256-wwDHuyh4zMi0XCjIK7dUWiscPA+r8zLEvomuul6nlyQ=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ sfml ];
-  cmakeFlags = [
-    "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
-    "-DCSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
-  ];
-
-  meta = {
-    homepage = "https://www.sfml-dev.org/";
-    description = "Simple and fast multimedia library";
-    longDescription = ''
-      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
-      It provides access to windowing, graphics, audio and network.
-      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
-    '';
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ jpdoyle ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fabfc2ffb32..83b3b32b2d2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22948,8 +22948,6 @@ with pkgs;
 
   simpleitk = callPackage ../development/libraries/simpleitk { lua = lua5_4; };
 
-  csfml = callPackage ../development/libraries/csfml { };
-
   sharness = callPackage ../development/libraries/sharness { };
 
   shibboleth-sp = callPackage ../development/libraries/shibboleth-sp { };
