From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deal: use pytest-cov-stub
Date: Thu, 12 Dec 2024 04:37:43 +0000
Message-ID: <364461.patch.ff41393559e9@nixpkgs.nixlore.dev>
In-Reply-To: <364461@nixpkgs.nixlore.dev>
References: <364461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364461/commits/ff41393559e9c29e82d9b73af2945e4183710789
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deal/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/deal/default.nix b/pkgs/development/python-modules/deal/default.nix
index 2af4c31acca7..99c962e5e814 100644
--- a/pkgs/development/python-modules/deal/default.nix
+++ b/pkgs/development/python-modules/deal/default.nix
@@ -9,6 +9,7 @@
   hypothesis,
   marshmallow,
   pygments,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   sphinx,
@@ -31,15 +32,6 @@ buildPythonPackage rec {
     hash = "sha256-4orpoYfPGSvquhg9w63uUe8QbBa2RUpxaEJ9uy28+fU=";
   };
 
-  postPatch = ''
-    # don't do coverage
-    substituteInPlace pyproject.toml \
-      --replace-fail '"--cov-fail-under=100",' "" \
-      --replace-fail '"--cov=deal",' "" \
-      --replace-fail '"--cov-report=html",' "" \
-      --replace-fail '"--cov-report=term-missing:skip-covered",' ""
-  '';
-
   build-system = [ flit-core ];
 
   dependencies = [
@@ -53,6 +45,7 @@ buildPythonPackage rec {
     docstring-parser
     hypothesis
     marshmallow
+    pytest-cov-stub
     pytestCheckHook
     sphinx
     urllib3
