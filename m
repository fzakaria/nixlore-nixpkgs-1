From: "John Rodewald" <jnrodewald99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: fix Darwin build
Date: Mon, 26 May 2025 03:05:47 +0000
Message-ID: <410988.patch.114e0384d50c@nixpkgs.nixlore.dev>
In-Reply-To: <410988@nixpkgs.nixlore.dev>
References: <410988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410988/commits/114e0384d50c84378a0e8546e40d334244b345c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin builds are fixed in master, but the change is unreleased.

(cherry picked from commit e32ab66ae1bff15d6a3ed9f6814ad514dd62e0ed)
---
 pkgs/by-name/gc/gcli/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index 135790f60afc..36b9e3b2cf93 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   byacc,
   flex,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-N5dzGhyXPDWcm/cNUSUQt4rR+PzaD1OUssRO3Sdfmoo=";
   };
 
+  patches = [
+    # Darwin builds are fixed in master, but the change is unreleased.
+    (fetchpatch {
+      name = "darwin-build-fix.patch";
+      url = "https://github.com/herrhotzenplotz/gcli/commit/720e372250fd363bdd90e9452907508563e30f93.patch";
+      hash = "sha256-TpjIisje20YObN2wf8iQlwHlY5kg0S7xTkUWxAmK+po=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     byacc
