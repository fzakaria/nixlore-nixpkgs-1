From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tenacity: 9.1.2 -> 9.1.4
Date: Wed, 30 Apr 2025 18:54:24 +0000
Message-ID: <403127.patch.3cdadc602513@nixpkgs.nixlore.dev>
In-Reply-To: <403127@nixpkgs.nixlore.dev>
References: <403127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403127/commits/3cdadc60251373b1279a6c9a40623e072ef6c518
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tenacity/default.nix         | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
index a57e4dfddebd..24b61b85a87a 100644
--- a/pkgs/development/python-modules/tenacity/default.nix
+++ b/pkgs/development/python-modules/tenacity/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pytest-asyncio,
   pytestCheckHook,
   setuptools-scm,
@@ -12,28 +11,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tenacity";
-  version = "9.1.2";
+  version = "9.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jd";
     repo = "tenacity";
     tag = finalAttrs.version;
-    hash = "sha256-RmoW3gwblwoM4L9QTuc/7gLJJOSxMUYv7FmWxdf/KxE=";
+    hash = "sha256-JiWfIlStps3HZQw4KEohKAUWWZtMAuluXXzvqU+p8V4=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/jd/tenacity/commit/eed7d785e667df145c0e3eeddff59af64e4e860d.patch";
-      includes = [
-        "tenacity/__init__.py"
-        "tests/test_asyncio.py"
-        "tests/test_issue_478.py"
-      ];
-      hash = "sha256-TMhBjRmG7pBP3iKq83RQzkV9yO2TEcA+3mo9cz6daxs=";
-    })
-  ];
-
   build-system = [ setuptools-scm ];
 
   nativeCheckInputs = [
