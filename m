From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rpds-py: specify the interpreter version to maturin
Date: Sat, 14 Dec 2024 17:32:59 +0000
Message-ID: <365220.patch.c0ce5813c64a@nixpkgs.nixlore.dev>
In-Reply-To: <365220@nixpkgs.nixlore.dev>
References: <365220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365220/commits/c0ce5813c64a2a63f1d522e507ee5921895034fc
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for cross-compiling cloud-init
---
 pkgs/development/python-modules/rpds-py/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 3b6747759867..d61a5ace9f1c 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -9,6 +9,7 @@
   rustc,
   rustPlatform,
   libiconv,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -30,6 +31,8 @@ buildPythonPackage rec {
     hash = "sha256-caNEmU3K5COYa/UImE4BZYaFTc3Csi3WmnBSbFN3Yn8=";
   };
 
+  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
+
   nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
