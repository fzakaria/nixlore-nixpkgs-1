From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] craft-archives: 1.2.0 -> 2.0.0
Date: Fri, 04 Oct 2024 10:33:05 +0000
Message-ID: <346400.patch.464b65e0b354@nixpkgs.nixlore.dev>
In-Reply-To: <346400@nixpkgs.nixlore.dev>
References: <346400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346400/commits/464b65e0b3541abe33b9c682c41011202437c14d
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/craft-archives/default.nix     | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/craft-archives/default.nix b/pkgs/development/python-modules/craft-archives/default.nix
index 6369acc78208..f401b5fb5294 100644
--- a/pkgs/development/python-modules/craft-archives/default.nix
+++ b/pkgs/development/python-modules/craft-archives/default.nix
@@ -6,7 +6,7 @@
   launchpadlib,
   lazr-restfulclient,
   overrides,
-  pydantic_1,
+  pydantic,
   setuptools,
   setuptools-scm,
   tabulate,
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "craft-archives";
-  version = "1.2.0";
+  version = "2.0.0";
 
   pyproject = true;
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-archives";
     rev = "refs/tags/${version}";
-    hash = "sha256-4BYRwuBDKFbVvK805e+L4ZR8wtS8GHHYteexH4YZmSE=";
+    hash = "sha256-BrKyOdfbwt9qU5Bt/kX/+GgxH7LCFmmFg4mevBWVp2I=";
   };
 
   postPatch = ''
@@ -36,16 +36,13 @@ buildPythonPackage rec {
       --replace-fail "setuptools==67.7.2" "setuptools"
   '';
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     launchpadlib
     lazr-restfulclient
     overrides
-    pydantic_1
+    pydantic
     tabulate
   ];
 
