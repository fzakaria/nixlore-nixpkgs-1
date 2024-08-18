From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uv: format with nixfmt
Date: Sun, 18 Aug 2024 06:34:48 +0000
Message-ID: <335526.patch.ed9274081836@nixpkgs.nixlore.dev>
In-Reply-To: <335526@nixpkgs.nixlore.dev>
References: <335526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335526/commits/ed9274081836aaa3befac122e3ad6c84266354cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 49 +++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 32fc0847edc0..711443c596af 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, cmake
-, darwin
-, fetchFromGitHub
-, installShellFiles
-, libiconv
-, pkg-config
-, python3Packages
-, rustPlatform
-, stdenv
-, testers
-, uv
-, nix-update-script
+{
+  lib,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  installShellFiles,
+  libiconv,
+  pkg-config,
+  python3Packages,
+  rustPlatform,
+  stdenv,
+  testers,
+  uv,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -44,13 +45,14 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     libiconv
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.SystemConfiguration
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
 
   dontUseCmakeConfigure = true;
 
-  cargoBuildFlags = [ "--package" "uv" ];
+  cargoBuildFlags = [
+    "--package"
+    "uv"
+  ];
 
   postInstall = ''
     export HOME=$TMPDIR
@@ -60,14 +62,10 @@ python3Packages.buildPythonApplication rec {
       --zsh <($out/bin/uv --generate-shell-completion zsh)
   '';
 
-  pythonImportsCheck = [
-    "uv"
-  ];
+  pythonImportsCheck = [ "uv" ];
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = uv;
-    };
+    tests.version = testers.testVersion { package = uv; };
     updateScript = nix-update-script { };
   };
 
@@ -75,7 +73,10 @@ python3Packages.buildPythonApplication rec {
     description = "Extremely fast Python package installer and resolver, written in Rust";
     homepage = "https://github.com/astral-sh/uv";
     changelog = "https://github.com/astral-sh/uv/blob/${src.rev}/CHANGELOG.md";
-    license = with lib.licenses; [ asl20 mit ];
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "uv";
   };
