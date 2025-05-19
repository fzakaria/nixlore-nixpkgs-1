From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.pysigma-backend-loki: disable out-dated tests
Date: Mon, 19 May 2025 22:43:29 +0000
Message-ID: <408884.patch.93c318a345e8@nixpkgs.nixlore.dev>
In-Reply-To: <408884@nixpkgs.nixlore.dev>
References: <408884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408884/commits/93c318a345e81f40e6b84e6bfcdcc58d2fedfc62
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 13d88232f69d798dfd7079c580b833470261fbaa)
---
 .../python-modules/pysigma-backend-loki/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 86675b22a6bf..983b4122dba1 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -29,6 +29,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sigma.backends.loki" ];
 
+  disabledTestPaths = [
+    # Tests are out-dated
+    "tests/test_backend_loki_field_modifiers.py"
+  ];
+
   meta = with lib; {
     description = "Library to support the loki backend for pySigma";
     homepage = "https://github.com/grafana/pySigma-backend-loki";
