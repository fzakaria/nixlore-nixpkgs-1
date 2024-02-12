From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.aiobotocore: 2.8.0 -> 2.11.2
Date: Mon, 12 Feb 2024 05:07:52 +0000
Message-ID: <288209.patch.f753ca8307e2@nixpkgs.nixlore.dev>
In-Reply-To: <288209@nixpkgs.nixlore.dev>
References: <288209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288209/commits/f753ca8307e248a9f357c7e7b60d81264ab6560d
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <nix@dotlambda.de>
---
 .../python-modules/aiobotocore/default.nix         | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index 006bd358d7c2..dd54ea280ff0 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -8,6 +8,7 @@
 , flask
 , flask-cors
 , moto
+, setuptools
 , pytest-asyncio
 , pytestCheckHook
 , pythonOlder
@@ -16,8 +17,8 @@
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.8.0";
-  format = "setuptools";
+  version = "2.11.2";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -25,18 +26,13 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-mVG3dCz9DnExteUFhvTGjZu81E0KbrObP3OX0w/OVzU=";
+    hash = "sha256-H9nsLPxjv3H5y6+5piBt6Pb+Wks4vwOitM+WQtyViPs=";
   };
 
-  # Relax version constraints: aiobotocore works with newer botocore versions
-  # the pinning used to match some `extras_require` we're not using.
-  postPatch = ''
-    sed -i "s/'botocore>=.*'/'botocore'/" setup.py
-  '';
-
   propagatedBuildInputs = [
     aiohttp
     aioitertools
+    setuptools
     botocore
     wrapt
   ];
