From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.dask: 2024.11.2 -> 2024.12.1
Date: Tue, 03 Dec 2024 23:49:47 +0000
Message-ID: <361602.patch.d415f31d80b1@nixpkgs.nixlore.dev>
In-Reply-To: <361602@nixpkgs.nixlore.dev>
References: <361602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361602/commits/d415f31d80b14f0c7658edaa4fce9f1004f8d8c4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/dask/dask/compare/refs/tags/2024.11.2...2024.12.1

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 .../python-modules/dask/default.nix           | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 21a4324be797..93b38b11b1f7 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -39,14 +39,14 @@
 let
   self = buildPythonPackage rec {
     pname = "dask";
-    version = "2024.11.2";
+    version = "2024.12.1";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "dask";
       repo = "dask";
-      rev = "refs/tags/${version}";
-      hash = "sha256-mAdjsfXzHGJ37m4nQbi+A+4qrL/CHcQNuoGaeU9Nwwo=";
+      tag = version;
+      hash = "sha256-QqvdldAHW2UYt1NXfk3Aa+oe97e+OpRbF8d6eKV3OJ4=";
     };
 
     build-system = [ setuptools ];
@@ -64,10 +64,15 @@ let
 
     optional-dependencies = lib.fix (self: {
       array = [ numpy ];
-      complete = [
-        pyarrow
-        lz4
-      ] ++ self.array ++ self.dataframe ++ self.distributed ++ self.diagnostics;
+      complete =
+        [
+          pyarrow
+          lz4
+        ]
+        ++ self.array
+        ++ self.dataframe
+        ++ self.distributed
+        ++ self.diagnostics;
       dataframe = [
         # dask-expr -> circular dependency with dask-expr
         numpy
