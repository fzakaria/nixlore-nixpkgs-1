From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aemet-opendata: 0.4.7 -> 0.4.8
Date: Mon, 19 Feb 2024 12:08:56 +0000
Message-ID: <289953.patch.520579c43595@nixpkgs.nixlore.dev>
In-Reply-To: <289953@nixpkgs.nixlore.dev>
References: <289953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289953/commits/520579c4359565af892b82ecbb95a8112c07c4c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/AEMET-OpenData/compare/refs/tags/0.4.7...0.4.8

Changelog: https://github.com/Noltari/AEMET-OpenData/releases/tag/0.4.8
---
 .../python-modules/aemet-opendata/default.nix        | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aemet-opendata/default.nix b/pkgs/development/python-modules/aemet-opendata/default.nix
index 6960b390ed03..c62aa6aa9678 100644
--- a/pkgs/development/python-modules/aemet-opendata/default.nix
+++ b/pkgs/development/python-modules/aemet-opendata/default.nix
@@ -4,16 +4,13 @@
 , fetchFromGitHub
 , geopy
 , pythonOlder
-, requests
 , setuptools
-, urllib3
-, wheel
 }:
 
 buildPythonPackage rec {
   pname = "aemet-opendata";
-  version = "0.4.7";
-  format = "pyproject";
+  version = "0.4.8";
+  pyproject = true;
 
   disabled = pythonOlder "3.11";
 
@@ -21,19 +18,16 @@ buildPythonPackage rec {
     owner = "Noltari";
     repo = "AEMET-OpenData";
     rev = "refs/tags/${version}";
-    hash = "sha256-kmU2HtNyYhfwWQv6asOtDpLZ6+O+eEICzBNLxUhAwaY=";
+    hash = "sha256-rOkdDOn8jBZvrZUMmGm4ku/UDlRpQBAjZauNENOWNhg=";
   };
 
   nativeBuildInputs = [
     setuptools
-    wheel
   ];
 
   propagatedBuildInputs = [
     aiohttp
     geopy
-    requests
-    urllib3
   ];
 
   # no tests implemented
