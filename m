From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.setuptools: Fix ModuleNotFound: distutils for byte_compile
Date: Thu, 18 Jul 2024 13:50:51 +0000
Message-ID: <328182.patch.14de765006c0@nixpkgs.nixlore.dev>
In-Reply-To: <328182@nixpkgs.nixlore.dev>
References: <328182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328182/commits/14de765006c07161254a0214fd4571152b930301
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix solve python 3.12 support for python3Packages.thrift. And maybe
other?
---
 pkgs/development/python-modules/setuptools/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 3bc6b0f9a6b1..a7eae29719bf 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   python,
   wheel,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,13 @@ buildPythonPackage rec {
   patches = [
     ./tag-date.patch
     ./setuptools-distutils-C++.patch
+    (fetchpatch {
+      # PR: https://github.com/pypa/setuptools/pull/4484
+      # Fix error, ModuleNotFoundError: No module named 'distutils', for function byte_compile
+      name = "fix-byte-complie.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/pypa/setuptools/pull/4484.patch";
+      sha256 = "sha256-gVE/D/w8cTRh2GMFDs6XeNprtpVitMNNmgo0e0Zz33k=";
+    })
   ];
 
   nativeBuildInputs = [ wheel ];
