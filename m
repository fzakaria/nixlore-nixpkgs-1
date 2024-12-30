From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynecil: 2.0.2 -> 3.0.1
Date: Mon, 30 Dec 2024 10:07:14 +0000
Message-ID: <369339.patch.6b9dfa5c5656@nixpkgs.nixlore.dev>
In-Reply-To: <369339@nixpkgs.nixlore.dev>
References: <369339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369339/commits/6b9dfa5c565680a09bce67972c9d654610d07666
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tr4nt0r/pynecil/compare/refs/tags/v2.0.2...v3.0.1

Changelog: https://github.com/tr4nt0r/pynecil/releases/tag/v3.0.1
---
 pkgs/development/python-modules/pynecil/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pynecil/default.nix b/pkgs/development/python-modules/pynecil/default.nix
index d5e182f4b541..3e4ba20a1634 100644
--- a/pkgs/development/python-modules/pynecil/default.nix
+++ b/pkgs/development/python-modules/pynecil/default.nix
@@ -1,4 +1,5 @@
 {
+  aiohttp,
   bleak,
   buildPythonPackage,
   fetchFromGitHub,
@@ -12,22 +13,27 @@
 
 buildPythonPackage rec {
   pname = "pynecil";
-  version = "2.0.2";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tr4nt0r";
     repo = "pynecil";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JvLHzWFhvttix1BzFM6enrboGLQhgXK82ld55I/iA/s=";
+    hash = "sha256-Z4QuX562LKDtNbl1rWcnJbB3Qw0ZaQcJskPPy7DWvQs=";
   };
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   build-system = [
     hatch-regex-commit
     hatchling
   ];
 
-  dependencies = [ bleak ];
+  dependencies = [
+    aiohttp
+    bleak
+  ];
 
   pythonImportsCheck = [ "pynecil" ];
 
