From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.url-normalize: 1.4.3 -> 2.2.1
Date: Tue, 06 May 2025 11:02:01 +0000
Message-ID: <404612.patch.c46b6e9af11a@nixpkgs.nixlore.dev>
In-Reply-To: <404612@nixpkgs.nixlore.dev>
References: <404612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404612/commits/c46b6e9af11a4902f6fd9eadc33b578fbd0421a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niksite/url-normalize/compare/refs/tags/1.4.3...refs/tags/v2.2.1

Changelog: https://github.com/niksite/url-normalize/blob/v2.2.1/CHANGELOG.md
---
 .../python-modules/url-normalize/default.nix  | 46 ++++++-------------
 1 file changed, 15 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/url-normalize/default.nix b/pkgs/development/python-modules/url-normalize/default.nix
index b914c8ae61eb..d800fb80b7a4 100644
--- a/pkgs/development/python-modules/url-normalize/default.nix
+++ b/pkgs/development/python-modules/url-normalize/default.nix
@@ -2,58 +2,42 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  poetry-core,
-  pytest-flakes,
-  pytest-mock,
+  idna,
+  pytest-cov-stub,
   pytest-socket,
   pytestCheckHook,
-  six,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "url-normalize";
-  version = "1.4.3";
-  format = "pyproject";
+  version = "2.2.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niksite";
-    repo = pname;
-    rev = version;
-    hash = "sha256-WE3MM9B/voI23taFbLp2FYhl0uxOfuUWsaCTBG1hyiY=";
+    repo = "url-normalize";
+    tag = "v${version}";
+    hash = "sha256-ZFY1KMEHvteMFVM3QcYjCiTz3dLxRWyv/dZQMzVxGvo=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ six ];
+  dependencies = [ idna ];
 
   nativeCheckInputs = [
-    pytest-flakes
-    pytest-mock
+    pytest-cov-stub
     pytest-socket
     pytestCheckHook
   ];
 
-  patches = [
-    # Switch to poetry-core, https://github.com/niksite/url-normalize/pull/28
-    (fetchpatch {
-      name = "switch-to-poetry-core.patch";
-      url = "https://github.com/niksite/url-normalize/commit/b8557b10c977b191cc9d37e6337afe874a24ad08.patch";
-      hash = "sha256-SVCQATV9V6HbLmjOHs7V7eBagO0PuqZLubIJghBYfQQ=";
-    })
-  ];
-
-  postPatch = ''
-    sed -i "/--cov/d" tox.ini
-    sed -i "/--flakes/d" tox.ini
-  '';
-
   pythonImportsCheck = [ "url_normalize" ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/niksite/url-normalize/blob/${src.tag}/CHANGELOG.md";
     description = "URL normalization for Python";
     homepage = "https://github.com/niksite/url-normalize";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
