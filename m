From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/96] python313Packages.onvif-zeep-async: 3.2.3 -> 3.2.5
Date: Wed, 05 Feb 2025 19:51:05 +0000
Message-ID: <379685.patch.895bce3087d9@nixpkgs.nixlore.dev>
In-Reply-To: <379685@nixpkgs.nixlore.dev>
References: <379685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379685/commits/895bce3087d90fd3154de7cfa8ddf90df426c776
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v3.2.5
---
 .../python-modules/onvif-zeep-async/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-zeep-async/default.nix b/pkgs/development/python-modules/onvif-zeep-async/default.nix
index c5cf75d8bcd7..22fbbbdbd725 100644
--- a/pkgs/development/python-modules/onvif-zeep-async/default.nix
+++ b/pkgs/development/python-modules/onvif-zeep-async/default.nix
@@ -6,12 +6,13 @@
   httpx,
   pythonOlder,
   setuptools,
+  yarl,
   zeep,
 }:
 
 buildPythonPackage rec {
   pname = "onvif-zeep-async";
-  version = "3.2.3";
+  version = "3.2.5";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +21,7 @@ buildPythonPackage rec {
     owner = "openvideolibs";
     repo = "python-onvif-zeep-async";
     tag = "v${version}";
-    hash = "sha256-guxep37d/MT9dp+sugfH0Ik2aIiwBSpx8x9Jj7OlNvw=";
+    hash = "sha256-tEJTVdFQXr2nz0DkuIUjNDSSZUdD457SMrNAUqqsiH8=";
   };
 
   build-system = [ setuptools ];
@@ -28,8 +29,9 @@ buildPythonPackage rec {
   dependencies = [
     ciso8601
     httpx
+    yarl
     zeep
-  ];
+  ] ++ zeep.optional-dependencies.async;
 
   pythonImportsCheck = [ "onvif" ];
 
