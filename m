From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyoverkiz: 1.13.14 -> 1.14.1
Date: Fri, 06 Sep 2024 19:34:01 +0000
Message-ID: <340175.patch.01bde83c642f@nixpkgs.nixlore.dev>
In-Reply-To: <340175@nixpkgs.nixlore.dev>
References: <340175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340175/commits/01bde83c642fa59f85e2a0e1f61e64cf420da54b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iMicknl/python-overkiz-api/releases/tag/v1.14.1
---
 .../python-modules/pyoverkiz/default.nix      | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index 0cc34cdc4b0b..e0efa2fd575f 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -7,7 +7,6 @@
   boto3,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   poetry-core,
   pyhumps,
   pytest-asyncio,
@@ -18,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pyoverkiz";
-  version = "1.13.14";
+  version = "1.14.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,24 +26,9 @@ buildPythonPackage rec {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     rev = "refs/tags/v${version}";
-    hash = "sha256-HlDydPreHe/O+fqVwjkwQlQx0o9UxI/fwA+idB02Gng=";
+    hash = "sha256-mpD8seRGZZ+1Rgg1ADFiFgYZ1JmLRNdscRwfXIK6Pr4=";
   };
 
-  patches = [
-    # https://github.com/iMicknl/python-overkiz-api/pull/1309
-    (fetchpatch2 {
-      url = "https://github.com/iMicknl/python-overkiz-api/commit/9e5bbec3fc88faac9dae0c0c001ed7582c4933e2.patch";
-      excludes = [ "poetry.lock" ];
-      hash = "sha256-KzagDvljkKoUJT+41o7Jv5OPLpPXQDeGmz3O/HOk1YQ=";
-    })
-    # https://github.com/iMicknl/python-overkiz-api/pull/1326
-    (fetchpatch2 {
-      name = "aiohttp-3.10-compat.patch";
-      url = "https://github.com/iMicknl/python-overkiz-api/commit/f745c0a9cd654579135624aa472723f85d301aed.patch";
-      hash = "sha256-FXyWLnbu0Kqe/dWrWdi4cvyttDQqexhHo0nTumfUo4g=";
-    })
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
