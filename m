From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyatmo: 8.0.3 -> 8.1.0
Date: Thu, 22 Aug 2024 07:45:25 +0000
Message-ID: <336492.patch.9086b3297131@nixpkgs.nixlore.dev>
In-Reply-To: <336492@nixpkgs.nixlore.dev>
References: <336492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336492/commits/9086b32971315b9b8dc2d1c59d509d95d259cb81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: jabesq-org/pyatmo@refs/tags/v8.0.3...v8.1.0

Changelog: https://github.com/jabesq/pyatmo/blob/v8.1.0/CHANGELOG.md
---
 .../python-modules/pyatmo/default.nix         | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyatmo/default.nix b/pkgs/development/python-modules/pyatmo/default.nix
index 9d76a23bc780..56deb7369327 100644
--- a/pkgs/development/python-modules/pyatmo/default.nix
+++ b/pkgs/development/python-modules/pyatmo/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pyatmo";
-  version = "8.0.3";
+  version = "8.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -26,20 +26,18 @@ buildPythonPackage rec {
     owner = "jabesq";
     repo = "pyatmo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-FnDXj+bY/TMdengnxgludXUTiZw9wpeFiNbWTIxrlzw=";
+    hash = "sha256-SRuBV7XWt4Myks7kbUzGAscggspUbRoLOvYNiorF8To=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "oauthlib~=3.1" "oauthlib" \
-      --replace "requests~=2.24" "requests"
-  '';
-
-  pythonRelaxDeps = [ "requests-oauthlib" ];
+  pythonRelaxDeps = [
+    "oauthlib"
+    "requests-oauthlib"
+    "requests"
+  ];
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     oauthlib
     requests
