From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wrapt: strip docs to remove optional sphinx dependency
Date: Mon, 27 Jan 2025 17:37:28 +0000
Message-ID: <377361.patch.659a202416f1@nixpkgs.nixlore.dev>
In-Reply-To: <377361@nixpkgs.nixlore.dev>
References: <377361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377361/commits/659a202416f1b7dd3a47664394d122f1fa7faaa0
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no tradition of providing doc outputs in nixpkgs, so this has no utility, but bloats the package's build closure.
---
 pkgs/development/python-modules/wrapt/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/wrapt/default.nix b/pkgs/development/python-modules/wrapt/default.nix
index 59c93a616376..eb9a100bed7b 100644
--- a/pkgs/development/python-modules/wrapt/default.nix
+++ b/pkgs/development/python-modules/wrapt/default.nix
@@ -4,8 +4,6 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  sphinxHook,
-  sphinx-rtd-theme,
 }:
 
 buildPythonPackage rec {
@@ -22,16 +20,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    sphinxHook
-    sphinx-rtd-theme
-  ];
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "wrapt" ];
