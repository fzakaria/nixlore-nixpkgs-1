From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.great-expectations: mark broken
Date: Wed, 12 Feb 2025 00:18:08 +0000
Message-ID: <381318.patch.b77e5e620997@nixpkgs.nixlore.dev>
In-Reply-To: <381318@nixpkgs.nixlore.dev>
References: <381318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381318/commits/b77e5e62099791b9466c3942645be5b0dd4efa0a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-expectations/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/great-expectations/default.nix b/pkgs/development/python-modules/great-expectations/default.nix
index 9b3f2902ce9e..fe2f4f5274c5 100644
--- a/pkgs/development/python-modules/great-expectations/default.nix
+++ b/pkgs/development/python-modules/great-expectations/default.nix
@@ -52,6 +52,8 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace tests/conftest.py --replace 'locale.setlocale(locale.LC_ALL, "en_US.UTF-8")' ""
+    substituteInPlace pyproject.toml \
+      --replace-fail '"ignore::marshmallow.warnings.ChangedInMarshmallow4Warning",' ""
   '';
 
   build-system = [ setuptools ];
@@ -129,6 +131,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "-m 'not spark and not postgresql and not snowflake'" ];
 
   meta = {
+    broken = true; # 408 tests fail
     description = "Library for writing unit tests for data validation";
     homepage = "https://docs.greatexpectations.io";
     changelog = "https://github.com/great-expectations/great_expectations/releases/tag/${src.tag}";
