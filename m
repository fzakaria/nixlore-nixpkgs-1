From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.faster-fifo: 1.4.5 -> 1.4.6
Date: Sat, 25 May 2024 10:45:39 +0000
Message-ID: <314549.patch.68400b42b0b2@nixpkgs.nixlore.dev>
In-Reply-To: <314549@nixpkgs.nixlore.dev>
References: <314549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314549/commits/68400b42b0b2cd52c7dd1274d4e4ff47783f3533
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alex-petrenko/faster-fifo/compare/v1.4.5...v1.4.6
---
 .../python-modules/faster-fifo/default.nix           | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/faster-fifo/default.nix b/pkgs/development/python-modules/faster-fifo/default.nix
index 63f0011a17a4..1b6d4a0ce90d 100644
--- a/pkgs/development/python-modules/faster-fifo/default.nix
+++ b/pkgs/development/python-modules/faster-fifo/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  stdenv,
-  gcc12Stdenv,
 
   # build-system
   cython,
@@ -14,22 +12,16 @@
   unittestCheckHook,
 }:
 
-let
-  stdenv' = if stdenv.isLinux then gcc12Stdenv else stdenv;
-in
 buildPythonPackage rec {
   pname = "faster-fifo";
-  version = "1.4.5";
+  version = "1.4.6";
   format = "pyproject";
 
-  # https://github.com/alex-petrenko/faster-fifo/issues/47\
-  stdenv = stdenv';
-
   src = fetchFromGitHub {
     owner = "alex-petrenko";
     repo = "faster-fifo";
     rev = "v${version}";
-    hash = "sha256-35kD+RWXwUXHG5leTVj4wY6hJAjDka69YczgSTIbCeg=";
+    hash = "sha256-vgaaIJTtNg2XqEZ9TB7tTMPJ9yMyWjtfdgNU/lcNLcg=";
   };
 
   nativeBuildInputs = [
