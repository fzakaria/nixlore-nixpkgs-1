From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tokei: migrate to by-name
Date: Tue, 20 Aug 2024 17:46:50 +0000
Message-ID: <336118.patch.935518dcb98e@nixpkgs.nixlore.dev>
In-Reply-To: <336118@nixpkgs.nixlore.dev>
References: <336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336118/commits/935518dcb98e56a07a54e95e57462c47a54ae880
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tokei: format with nixfmt-rfc-style

tokei: migrate
---
 pkgs/by-name/to/tokei/package.nix             | 47 +++++++++++++++++++
 pkgs/development/tools/misc/tokei/default.nix | 35 --------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 47 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/to/tokei/package.nix
 delete mode 100644 pkgs/development/tools/misc/tokei/default.nix

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
new file mode 100644
index 000000000000..a8e986a476f6
--- /dev/null
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  libiconv,
+  darwin,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tokei";
+  version = "13.0.0-alpha.1";
+
+  src = fetchFromGitHub {
+    owner = "XAMPPRocky";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-oKgTBfwOAP4fJzgN8NBR0KcuVD0caa9Qf3dkCb0zUR8=";
+  };
+
+  cargoHash = "sha256-NE6hw6rgSDOsmSD6JpOfBLgGKGPfPmHjpMIsqLOkH7M=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    libiconv
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  checkInputs = lib.optionals stdenv.isDarwin [ zlib ];
+
+  # enable all output formats
+  buildFeatures = [ "all" ];
+
+  meta = with lib; {
+    description = "Program that allows you to count your code, quickly";
+    longDescription = ''
+      Tokei is a program that displays statistics about your code. Tokei will show number of files, total lines within those files and code, comments, and blanks grouped by language.
+    '';
+    homepage = "https://github.com/XAMPPRocky/tokei";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [ gebner ];
+    mainProgram = "tokei";
+  };
+}
diff --git a/pkgs/development/tools/misc/tokei/default.nix b/pkgs/development/tools/misc/tokei/default.nix
deleted file mode 100644
index 4ada44511a3c..000000000000
--- a/pkgs/development/tools/misc/tokei/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, libiconv, Security, zlib }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tokei";
-  version = "13.0.0-alpha.1";
-
-  src = fetchFromGitHub {
-    owner = "XAMPPRocky";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-oKgTBfwOAP4fJzgN8NBR0KcuVD0caa9Qf3dkCb0zUR8=";
-  };
-
-  cargoHash = "sha256-NE6hw6rgSDOsmSD6JpOfBLgGKGPfPmHjpMIsqLOkH7M=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    libiconv Security
-  ];
-
-  checkInputs = lib.optionals stdenv.isDarwin [ zlib ];
-
-  # enable all output formats
-  buildFeatures = [ "all" ];
-
-  meta = with lib; {
-    description = "Program that allows you to count your code, quickly";
-    longDescription = ''
-      Tokei is a program that displays statistics about your code. Tokei will show number of files, total lines within those files and code, comments, and blanks grouped by language.
-    '';
-    homepage = "https://github.com/XAMPPRocky/tokei";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ gebner ];
-    mainProgram = "tokei";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3212fea5c7fc..3d1708ef2876 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13294,10 +13294,6 @@ with pkgs;
 
   toilet = callPackage ../tools/misc/toilet { };
 
-  tokei = callPackage ../development/tools/misc/tokei {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   tokio-console = callPackage ../development/tools/tokio-console { };
 
   toml2json = callPackage ../development/tools/toml2json { };
