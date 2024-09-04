From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-dataproc: 5.10.0 -> 5.10.2
Date: Wed, 04 Sep 2024 09:04:06 +0000
Message-ID: <339496.patch.f2ce02252a3c@nixpkgs.nixlore.dev>
In-Reply-To: <339496@nixpkgs.nixlore.dev>
References: <339496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339496/commits/f2ce02252a3cf6221743154ebe2c6cf099874bb6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-dataproc-v5.10.2/packages/google-cloud-dataproc/CHANGELOG.md
---
 .../python-modules/google-cloud-dataproc/default.nix  | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-dataproc/default.nix b/pkgs/development/python-modules/google-cloud-dataproc/default.nix
index 456411f13f9a..2e533b5ce9c4 100644
--- a/pkgs/development/python-modules/google-cloud-dataproc/default.nix
+++ b/pkgs/development/python-modules/google-cloud-dataproc/default.nix
@@ -16,19 +16,20 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-dataproc";
-  version = "5.10.0";
+  version = "5.10.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HjIv6DujcvnUPYgdr9z97VDaqpoZe6ReOA1vI7pQSWA=";
+    pname = "google_cloud_dataproc";
+    inherit version;
+    hash = "sha256-ajcy7dGltN9Yp8XPGYpmDBHPnYmuEL1/nuEkTh9iF3E=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     google-api-core
     grpc-google-iam-v1
     libcst
