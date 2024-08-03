From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.python-nvd3: migrate from `setup.py test`
Date: Sat, 03 Aug 2024 03:20:00 +0000
Message-ID: <331903.patch.537b11289a2c@nixpkgs.nixlore.dev>
In-Reply-To: <331903@nixpkgs.nixlore.dev>
References: <331903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331903/commits/537b11289a2c2c26675c8ef168cf6873560e1e2d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-nvd3/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
index a293ee90d157..df05468d009b 100644
--- a/pkgs/development/python-modules/python-nvd3/default.nix
+++ b/pkgs/development/python-modules/python-nvd3/default.nix
@@ -5,7 +5,7 @@
   python-slugify,
   jinja2,
   setuptools,
-  coverage,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -25,11 +25,10 @@ buildPythonPackage rec {
     jinja2
     setuptools
   ];
-  nativeCheckInputs = [ coverage ];
 
-  checkPhase = ''
-    coverage run --source=nvd3 setup.py test
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tests.py" ];
 
   meta = with lib; {
     homepage = "https://github.com/areski/python-nvd3";
