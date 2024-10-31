From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.microsoft-kiota-serialization-multipart: 0.1.0 -> 1.6.0
Date: Thu, 31 Oct 2024 17:45:03 +0000
Message-ID: <352671.patch.4fbed9d9a624@nixpkgs.nixlore.dev>
In-Reply-To: <352671@nixpkgs.nixlore.dev>
References: <352671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352671/commits/4fbed9d9a624d1f5113d1bd6ab58e2d1ca96ff76
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                                | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
index 543a306d1403..b1e483dc09cd 100644
--- a/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-serialization-multipart/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  flit-core,
+  poetry-core,
   microsoft-kiota-abstractions,
   microsoft-kiota-serialization-json,
   pytest-asyncio,
@@ -13,19 +13,21 @@
 
 buildPythonPackage rec {
   pname = "microsoft-kiota-serialization-multipart";
-  version = "0.1.0";
+  version = "1.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "microsoft";
-    repo = "kiota-serialization-multipart-python";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-OGX6vX02928F1uCP8bF/q1Z5aDrdj29iQNOITzF2LQI=";
+    repo = "kiota-python";
+    rev = "refs/tags/${pname}-v${version}";
+    hash = "sha256-OlQ4Goz/cVAshBv0KUVBnBLMvSk982QFIgh25SJCSwM=";
   };
 
-  build-system = [ flit-core ];
+  sourceRoot = "source/packages/serialization/multipart/";
+
+  build-system = [ poetry-core ];
 
   dependencies = [ microsoft-kiota-abstractions ];
 
@@ -40,8 +42,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Multipart serialization implementation for Kiota clients in Python";
-    homepage = "https://github.com/microsoft/kiota-serialization-multipart-python";
-    changelog = "https://github.com/microsoft/kiota-serialization-multipart-python/blob/${version}/CHANGELOG.md";
+    homepage = "https://github.com/microsoft/kiota-python";
+    changelog = "https://github.com/microsoft/kiota-python/releases/tag/microsoft-kiota-serialization-multipart-v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
