From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] podofo_0_10: rename and alias attr from podofo010, adopt, top-level, 0.10.4 -> 0.10.5, remove unused deps expat and lua, remove unnecesarry build output lib
Date: Sun, 01 Jun 2025 01:13:48 +0000
Message-ID: <412792.patch.6fff083f648a@nixpkgs.nixlore.dev>
In-Reply-To: <412792@nixpkgs.nixlore.dev>
References: <412792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412792/commits/6fff083f648a83fa39b59f7e9e4f92fd7bbba36c
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podofo_0_10/package.nix      | 68 +++++++++++++++++++
 pkgs/development/libraries/podofo/0.10.x.nix | 71 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 pkgs/top-level/all-packages.nix              |  3 +-
 4 files changed, 70 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/po/podofo_0_10/package.nix
 delete mode 100644 pkgs/development/libraries/podofo/0.10.x.nix

diff --git a/pkgs/by-name/po/podofo_0_10/package.nix b/pkgs/by-name/po/podofo_0_10/package.nix
new file mode 100644
index 000000000000..6f82a5c9c7b2
--- /dev/null
+++ b/pkgs/by-name/po/podofo_0_10/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fontconfig,
+  freetype,
+  libidn,
+  libjpeg,
+  libpng,
+  libtiff,
+  libxml2,
+  openssl,
+  pkg-config,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "podofo";
+  version = "0.10.5";
+
+  src = fetchFromGitHub {
+    owner = "podofo";
+    repo = "podofo";
+    rev = finalAttrs.version;
+    hash = "sha256-lYykDGhxFWLwuZhfBIgbw3B0SEhrAP7vLNNXsPKRFZw=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libidn
+    libjpeg
+    libpng
+    libtiff
+    libxml2
+    openssl
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DPODOFO_BUILD_STATIC=${if stdenv.hostPlatform.isStatic then "ON" else "OFF"}"
+    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
+  ];
+
+  meta = {
+    homepage = "https://github.com/podofo/podofo";
+    description = "Library to work with the PDF file format";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [
+      kuflierl
+    ];
+  };
+})
diff --git a/pkgs/development/libraries/podofo/0.10.x.nix b/pkgs/development/libraries/podofo/0.10.x.nix
deleted file mode 100644
index a1d202232544..000000000000
--- a/pkgs/development/libraries/podofo/0.10.x.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  expat,
-  fontconfig,
-  freetype,
-  libidn,
-  libjpeg,
-  libpng,
-  libtiff,
-  libxml2,
-  lua5,
-  openssl,
-  pkg-config,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "podofo";
-  version = "0.10.4";
-
-  src = fetchFromGitHub {
-    owner = "podofo";
-    repo = "podofo";
-    rev = finalAttrs.version;
-    hash = "sha256-ZY+kyimLzAeEgvDaflXM7MbyzsGgivOnG1aBD9/ozbk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    expat
-    fontconfig
-    freetype
-    libidn
-    libjpeg
-    libpng
-    libtiff
-    libxml2
-    lua5
-    openssl
-    zlib
-  ];
-
-  cmakeFlags = [
-    "-DPODOFO_BUILD_STATIC=${if stdenv.hostPlatform.isStatic then "ON" else "OFF"}"
-    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
-  ];
-
-  meta = {
-    homepage = "https://github.com/podofo/podofo";
-    description = "Library to work with the PDF file format";
-    platforms = lib.platforms.all;
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2ec215065942..440261a6beb0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1526,6 +1526,7 @@ mapAliases {
   plots = throw "'plots' has been replaced by 'gnome-graphs'"; # Added 2025-02-05
   pltScheme = racket; # just to be sure
   poac = cabinpkg; # Added 2025-01-22
+  podofo010 = podofo_0_10; # Added 2025-06-01
   polkit-kde-agent = throw ''
     The top-level polkit-kde-agent alias has been removed.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf64a3e6cbb1..884d6189fe0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9291,7 +9291,6 @@ with pkgs;
 
   place-cursor-at = haskell.lib.compose.justStaticExecutables haskellPackages.place-cursor-at;
 
-  podofo010 = callPackage ../development/libraries/podofo/0.10.x.nix { };
   podofo = podofo_0_9;
 
   poppler = callPackage ../development/libraries/poppler { lcms = lcms2; };
@@ -12007,7 +12006,7 @@ with pkgs;
   calcmysky = qt6Packages.callPackage ../applications/science/astronomy/calcmysky { };
 
   calibre = callPackage ../by-name/ca/calibre/package.nix {
-    podofo = podofo010;
+    podofo = podofo_0_10;
   };
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
