From: "Iwan" <tracnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unfs3: fix build on gcc-14
Date: Tue, 11 Mar 2025 20:41:51 +0000
Message-ID: <389081.patch.afceaf4fb370@nixpkgs.nixlore.dev>
In-Reply-To: <389081@nixpkgs.nixlore.dev>
References: <389081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389081/commits/afceaf4fb3701df79622aec3ddb05d9c82900cbb
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unfs3/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/pkgs/by-name/un/unfs3/package.nix b/pkgs/by-name/un/unfs3/package.nix
index 0548512aa400..72d0b32f98bf 100644
--- a/pkgs/by-name/un/unfs3/package.nix
+++ b/pkgs/by-name/un/unfs3/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch2,
   lib,
   stdenv,
   flex,
@@ -7,6 +8,8 @@
   autoreconfHook,
   pkg-config,
   libtirpc,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +23,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-5iAriIutBhwyZVS7AG2fnkrHOI7pNAKfYv062Cy0WXw=";
   };
 
+  patches = [
+    # Fix implicit declaration warning with GCC 14
+    (fetchpatch2 {
+      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/152dc14a65a89f253294cc5b4c96cf0d6658711a/main/unfs3/implicit.patch";
+      hash = "sha256-zrF87fJhc8mDgIs0vsMoqIHYQPtKWn2XMBSePvHOByA=";
+    })
+  ];
+
   nativeBuildInputs = [
     flex
     bison
@@ -33,6 +44,22 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # no test suite
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/unfsd";
+  versionCheckProgramArg = [ "-h" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "${pname}-(.*)"
+      ];
+    };
+  };
+
   meta = {
     description = "User-space NFSv3 file system server";
 
