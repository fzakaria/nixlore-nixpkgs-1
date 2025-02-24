From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.embedding-reader: Fix build
Date: Mon, 24 Feb 2025 04:40:25 +0000
Message-ID: <384681.patch.8a019c473ff7@nixpkgs.nixlore.dev>
In-Reply-To: <384681@nixpkgs.nixlore.dev>
References: <384681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384681/commits/8a019c473ff7add6b6123f4d3281d25ff1487915
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency "tqdm" was missing. Also, I changed
"propagatedBuildInputs" to "dependencies" as its my understanding that
that is now a best practice.
---
 pkgs/development/python-modules/embedding-reader/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/embedding-reader/default.nix b/pkgs/development/python-modules/embedding-reader/default.nix
index 67ecc02e5429..b585c85fde17 100644
--- a/pkgs/development/python-modules/embedding-reader/default.nix
+++ b/pkgs/development/python-modules/embedding-reader/default.nix
@@ -7,6 +7,7 @@
   pandas,
   pyarrow,
   pytestCheckHook,
+  tqdm,
 }:
 
 buildPythonPackage rec {
@@ -23,11 +24,12 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "pyarrow" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     fsspec
     numpy
     pandas
     pyarrow
+    tqdm
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
