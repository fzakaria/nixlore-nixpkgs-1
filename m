From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.duckdb-engine: 0.13.2 -> 0.13.4
Date: Fri, 01 Nov 2024 12:15:56 +0000
Message-ID: <352852.patch.9c9b745ed712@nixpkgs.nixlore.dev>
In-Reply-To: <352852@nixpkgs.nixlore.dev>
References: <352852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352852/commits/9c9b745ed712383c4eddebfa05ab4ea9c4744bc2
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duckdb-engine/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index cf5b3ed3568d..6c77fc97c016 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -9,6 +9,7 @@
   duckdb,
   hypothesis,
   pandas,
+  pyarrow,
   poetry-core,
   pytest-remotedata,
   snapshottest,
@@ -18,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "duckdb-engine";
-  version = "0.13.2";
+  version = "0.13.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -27,7 +28,7 @@ buildPythonPackage rec {
     repo = "duckdb_engine";
     owner = "Mause";
     rev = "refs/tags/v${version}";
-    hash = "sha256-zao8kzzQbnjwJqjHyqDkgmXa3E9nlBH2W0wh7Kjk/qw=";
+    hash = "sha256-B9vh8OILmRZKKznBbEkkm3zlAwGwMGdiuc378msiywE=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -48,6 +49,7 @@ buildPythonPackage rec {
     pandas
     pytest-remotedata
     typing-extensions
+    pyarrow
   ] ++ lib.optionals (pythonOlder "3.12") [
     # requires wasmer which is broken for python 3.12
     # https://github.com/wasmerio/wasmer-python/issues/778
