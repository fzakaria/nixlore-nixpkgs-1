From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alan: move to by-name
Date: Sun, 20 Apr 2025 03:18:14 +0000
Message-ID: <400242.patch.9656f3ca923a@nixpkgs.nixlore.dev>
In-Reply-To: <400242@nixpkgs.nixlore.dev>
References: <400242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400242/commits/9656f3ca923aa1c5123c3a12b303f66c0ad80e14
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alan/package.nix            | 60 +++++++++++++++++++++
 pkgs/development/compilers/alan/default.nix | 60 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/al/alan/package.nix
 delete mode 100644 pkgs/development/compilers/alan/default.nix

diff --git a/pkgs/by-name/al/alan/package.nix b/pkgs/by-name/al/alan/package.nix
new file mode 100644
index 000000000000..7e60a031a796
--- /dev/null
+++ b/pkgs/by-name/al/alan/package.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cgreen,
+  openjdk,
+  pkg-config,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alan";
+  version = "3.0beta8";
+
+  src = fetchFromGitHub {
+    owner = "alan-if";
+    repo = "alan";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-9F99rr7tdkaGPHtD92ecmUxO6xrjQDRhGtSTVbMLz30=";
+  };
+
+  postPatch = ''
+    patchShebangs --build bin
+    # The Makefiles have complex CFLAGS that don't allow separate control of optimization
+    sed -i 's/-O0/-O2/g' compiler/Makefile.common
+    sed -i 's/-Og/-O2/g' interpreter/Makefile.common
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/alan/examples
+    # Build the release tarball
+    make package
+    # The release tarball isn't split up into subdirectories
+    tar -xf alan*.tgz --strip-components=1 -C $out/share/alan
+    mv $out/share/alan/*.alan $out/share/alan/examples
+    chmod a-x $out/share/alan/examples/*.alan
+    mv $out/share/alan/{alan,arun} $out/bin
+    # a2a3 isn't included in the release tarball
+    cp bin/a2a3 $out/bin
+
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    cgreen
+    openjdk
+    pkg-config
+    which
+  ];
+
+  meta = {
+    homepage = "https://www.alanif.se/";
+    description = "Alan interactive fiction language";
+    license = lib.licenses.artistic2;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ neilmayhew ];
+  };
+})
diff --git a/pkgs/development/compilers/alan/default.nix b/pkgs/development/compilers/alan/default.nix
deleted file mode 100644
index 7e60a031a796..000000000000
--- a/pkgs/development/compilers/alan/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cgreen,
-  openjdk,
-  pkg-config,
-  which,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "alan";
-  version = "3.0beta8";
-
-  src = fetchFromGitHub {
-    owner = "alan-if";
-    repo = "alan";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-9F99rr7tdkaGPHtD92ecmUxO6xrjQDRhGtSTVbMLz30=";
-  };
-
-  postPatch = ''
-    patchShebangs --build bin
-    # The Makefiles have complex CFLAGS that don't allow separate control of optimization
-    sed -i 's/-O0/-O2/g' compiler/Makefile.common
-    sed -i 's/-Og/-O2/g' interpreter/Makefile.common
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/alan/examples
-    # Build the release tarball
-    make package
-    # The release tarball isn't split up into subdirectories
-    tar -xf alan*.tgz --strip-components=1 -C $out/share/alan
-    mv $out/share/alan/*.alan $out/share/alan/examples
-    chmod a-x $out/share/alan/examples/*.alan
-    mv $out/share/alan/{alan,arun} $out/bin
-    # a2a3 isn't included in the release tarball
-    cp bin/a2a3 $out/bin
-
-    runHook postInstall
-  '';
-
-  nativeBuildInputs = [
-    cgreen
-    openjdk
-    pkg-config
-    which
-  ];
-
-  meta = {
-    homepage = "https://www.alanif.se/";
-    description = "Alan interactive fiction language";
-    license = lib.licenses.artistic2;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ neilmayhew ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 548a6291147d..dd67fee295a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5803,8 +5803,6 @@ with pkgs;
     jdk = jdk8;
   };
 
-  alan = callPackage ../development/compilers/alan { };
-
   alan_2 = callPackage ../development/compilers/alan/2.nix { };
 
   armips = callPackage ../development/compilers/armips {
