From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wn: fix build
Date: Sun, 09 Feb 2025 21:01:29 +0000
Message-ID: <380723.patch.a161ff01c7de@nixpkgs.nixlore.dev>
In-Reply-To: <380723@nixpkgs.nixlore.dev>
References: <380723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380723/commits/a161ff01c7de59e6ee0949d1ac386a026ad653ea
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wn/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/wn/default.nix b/pkgs/development/python-modules/wn/default.nix
index 586f0cafd721..b742ee5902b4 100644
--- a/pkgs/development/python-modules/wn/default.nix
+++ b/pkgs/development/python-modules/wn/default.nix
@@ -4,8 +4,8 @@
   fetchPypi,
   pytestCheckHook,
   pythonOlder,
-  flit-core,
-  requests,
+  hatchling,
+  httpx,
   tomli,
 }:
 
@@ -14,17 +14,17 @@ buildPythonPackage rec {
   version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-TDvTNh+5cxgBoy9nuXItHOdtfbsP+3F16egZjUBSpak=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
-    requests
+  dependencies = [
+    httpx
     tomli
   ];
 
