From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bup: move to pkgs/by-name and reformat
Date: Tue, 27 Aug 2024 06:13:22 +0000
Message-ID: <337643.patch.a8f54fe6eaa4@nixpkgs.nixlore.dev>
In-Reply-To: <337643@nixpkgs.nixlore.dev>
References: <337643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337643/commits/a8f54fe6eaa4bb31a09a7fc8a2399085dc7498e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 881aca9e2056d6fe8e99314366832fb692440ec9)
---
 pkgs/by-name/bu/bup/package.nix   | 88 +++++++++++++++++++++++++++++++
 pkgs/tools/backup/bup/default.nix | 62 ----------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 88 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/bu/bup/package.nix
 delete mode 100644 pkgs/tools/backup/bup/default.nix

diff --git a/pkgs/by-name/bu/bup/package.nix b/pkgs/by-name/bu/bup/package.nix
new file mode 100644
index 000000000000..91fb2b3c3f71
--- /dev/null
+++ b/pkgs/by-name/bu/bup/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  perl,
+  pandoc,
+  python3,
+  git,
+
+  par2Support ? true,
+  par2cmdline ? null,
+}:
+
+assert par2Support -> par2cmdline != null;
+
+let
+  version = "0.33.4";
+
+  pythonDeps =
+    with python3.pkgs;
+    [
+      setuptools
+      tornado
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [
+      pyxattr
+      pylibacl
+      fuse
+    ];
+in
+
+stdenv.mkDerivation {
+  pname = "bup";
+  inherit version;
+
+  src = fetchFromGitHub {
+    repo = "bup";
+    owner = "bup";
+    rev = version;
+    hash = "sha256-9rWzHONcu4W/JcnDUGPbuGksroODbhdL6bNF+3Dd2ag=";
+  };
+
+  buildInputs = [
+    git
+    python3
+  ];
+  nativeBuildInputs = [
+    pandoc
+    perl
+    makeWrapper
+  ];
+
+  postPatch = "patchShebangs .";
+
+  dontAddPrefix = true;
+
+  makeFlags = [
+    "MANDIR=$(out)/share/man"
+    "DOCDIR=$(out)/share/doc/bup"
+    "BINDIR=$(out)/bin"
+    "LIBDIR=$(out)/lib/bup"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang
+    "-Wno-error=implicit-function-declaration -Wno-error=implicit-int";
+
+  postInstall = ''
+    wrapProgram $out/bin/bup \
+      --prefix PATH : ${lib.makeBinPath [ git par2cmdline ]} \
+      --prefix NIX_PYTHONPATH : ${lib.makeSearchPathOutput "lib" python3.sitePackages pythonDeps}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/bup/bup";
+    description = "Efficient file backup system based on the git packfile format";
+    mainProgram = "bup";
+    license = licenses.gpl2Plus;
+
+    longDescription = ''
+      Highly efficient file backup system based on the git packfile format.
+      Capable of doing *fast* incremental backups of virtual machine images.
+    '';
+
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ rnhmjoj ];
+  };
+}
diff --git a/pkgs/tools/backup/bup/default.nix b/pkgs/tools/backup/bup/default.nix
deleted file mode 100644
index c5ad1e44a0a1..000000000000
--- a/pkgs/tools/backup/bup/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper
-, perl, pandoc, python3, git
-, par2cmdline ? null, par2Support ? true
-}:
-
-assert par2Support -> par2cmdline != null;
-
-let
-  version = "0.33.4";
-
-  pythonDeps = with python3.pkgs; [ setuptools tornado ]
-    ++ lib.optionals (!stdenv.isDarwin) [ pyxattr pylibacl fuse ];
-in
-
-stdenv.mkDerivation {
-  pname = "bup";
-  inherit version;
-
-  src = fetchFromGitHub {
-    repo = "bup";
-    owner = "bup";
-    rev = version;
-    hash = "sha256-9rWzHONcu4W/JcnDUGPbuGksroODbhdL6bNF+3Dd2ag=";
-  };
-
-  buildInputs = [ git python3 ];
-  nativeBuildInputs = [ pandoc perl makeWrapper ];
-
-  postPatch = "patchShebangs .";
-
-  dontAddPrefix = true;
-
-  makeFlags = [
-    "MANDIR=$(out)/share/man"
-    "DOCDIR=$(out)/share/doc/bup"
-    "BINDIR=$(out)/bin"
-    "LIBDIR=$(out)/lib/bup"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration -Wno-error=implicit-int";
-
-  postInstall = ''
-    wrapProgram $out/bin/bup \
-      --prefix PATH : ${lib.makeBinPath [ git par2cmdline ]} \
-      --prefix NIX_PYTHONPATH : ${lib.makeSearchPathOutput "lib" python3.sitePackages pythonDeps}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/bup/bup";
-    description = "Efficient file backup system based on the git packfile format";
-    mainProgram = "bup";
-    license = licenses.gpl2Plus;
-
-    longDescription = ''
-      Highly efficient file backup system based on the git packfile format.
-      Capable of doing *fast* incremental backups of virtual machine images.
-    '';
-
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ rnhmjoj ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fc3bc28e3b0..ea6ed35d0fcf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6472,8 +6472,6 @@ with pkgs;
 
   bumpver = callPackage ../applications/version-management/bumpver { };
 
-  bup = callPackage ../tools/backup/bup { };
-
   bupstash = darwin.apple_sdk_11_0.callPackage ../tools/backup/bupstash { };
 
   burp = callPackage ../tools/backup/burp { };
