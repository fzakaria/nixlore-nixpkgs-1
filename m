From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python312Packages.pytest-harvest: drop useless pytest-runner, remove distutils usage
Date: Sun, 21 Jul 2024 14:20:16 +0000
Message-ID: <328922.patch.fb9a787bc2ee@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/fb9a787bc2eef3b63550b53147ab6762de4a2798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-harvest/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
index 65325851b770..35e5945c1a62 100644
--- a/pkgs/development/python-modules/pytest-harvest/default.nix
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
-  pytest-runner,
   pytest,
   decopatch,
   makefun,
@@ -34,11 +33,14 @@ buildPythonPackage rec {
   # we disable this file creation as it touches internet
   postPatch = ''
     echo "version = '${version}'" > pytest_harvest/_version.py
+
+    substituteInPlace pytest_harvest/tests/test_lazy_and_harvest.py \
+      --replace-fail "from distutils.version import LooseVersion" "from packaging.version import parse" \
+      --replace-fail "LooseVersion" "parse"
   '';
 
   nativeBuildInputs = [
     setuptools-scm
-    pytest-runner
   ];
 
   buildInputs = [ pytest ];
