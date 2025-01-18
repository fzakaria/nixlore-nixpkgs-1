From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] cc2538-bsl: 2.1-unstable-2023-10-03 -> 2.1-unstable-2025-01-14
Date: Sat, 18 Jan 2025 19:16:30 +0000
Message-ID: <374868.patch.7c4806723753@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/7c4806723753b73efb48fc6cb7937c7a251cbbd1
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JelmerT/cc2538-bsl/compare/4d64ac633dbaf29d098842c5937ed6eea2fd7c45...bb6471103c2bddd319e5fda46fe4e872ce1de407
---
 pkgs/by-name/cc/cc2538-bsl/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/cc/cc2538-bsl/package.nix b/pkgs/by-name/cc/cc2538-bsl/package.nix
index 1716511e545f..10a77623d62a 100644
--- a/pkgs/by-name/cc/cc2538-bsl/package.nix
+++ b/pkgs/by-name/cc/cc2538-bsl/package.nix
@@ -1,37 +1,28 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonApplication rec {
   pname = "cc2538-bsl";
-  version = "2.1-unstable-2023-10-03";
-  format = "pyproject";
+  version = "2.1-unstable-2025-01-14";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JelmerT";
     repo = "cc2538-bsl";
-    rev = "4d64ac633dbaf29d098842c5937ed6eea2fd7c45";
-    hash = "sha256-NX2jPYAz15bSucj/YR5E/0eJy/cbszSrNxyJHRsbXxo=";
+    rev = "bb6471103c2bddd319e5fda46fe4e872ce1de407";
+    hash = "sha256-iVdwwZozoFsHpLMiZq3i9wldfusAsCCZy6isKfvGqKo=";
   };
 
-  patches = [
-    (fetchpatch {
-      # fix extras specification in setup.py; https://github.com/JelmerT/cc2538-bsl/pull/143
-      url = "https://github.com/JelmerT/cc2538-bsl/commit/c70f58ec0222357db8020176711d6d45cf24da35.patch";
-      hash = "sha256-Rxm/TRcm87WgRfq60cu0loyrbJmZou09XYR7uhrhhj8=";
-    })
-  ];
-
   env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.1.dev0+g${lib.substring 0 7 src.rev}";
 
-  nativeBuildInputs = with python3Packages; [
+  build-system = with python3Packages; [
     setuptools-scm
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     intelhex
     pyserial
     python-magic
