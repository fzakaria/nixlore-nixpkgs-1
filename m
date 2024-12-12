From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.type-infer: unpin py3langid
Date: Thu, 12 Dec 2024 00:29:47 +0000
Message-ID: <364403.patch.1eca6fb65ed0@nixpkgs.nixlore.dev>
In-Reply-To: <364403@nixpkgs.nixlore.dev>
References: <364403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364403/commits/1eca6fb65ed0431e3706ebac231361cb24d47888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/type-infer/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index 2d9022520150..294769e7c3fb 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -30,7 +30,7 @@ in
 buildPythonPackage rec {
   pname = "type-infer";
   version = "0.0.20";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -41,11 +41,14 @@ buildPythonPackage rec {
     hash = "sha256-F+gfA7ofrbMEE5SrVt9H3s2mZKQLyr6roNUmL4EMJbI=";
   };
 
-  pythonRelaxDeps = [ "psutil" ];
+  pythonRelaxDeps = [
+    "psutil"
+    "py3langid"
+  ];
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     colorlog
     dataclasses-json
     langid
