From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pygitguardian: 1.17.0 -> 1.18.0
Date: Tue, 26 Nov 2024 11:53:30 +0000
Message-ID: <359255.patch.c582905e5a5e@nixpkgs.nixlore.dev>
In-Reply-To: <359255@nixpkgs.nixlore.dev>
References: <359255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359255/commits/c582905e5a5e5788c8e3101aaee4925045c1b774
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GitGuardian/py-gitguardian/compare/refs/tags/v1.17.0...v1.18.0

Changelog: https://github.com/GitGuardian/py-gitguardian/blob/v1.18.0/CHANGELOG.md
---
 pkgs/development/python-modules/pygitguardian/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygitguardian/default.nix b/pkgs/development/python-modules/pygitguardian/default.nix
index 1bd193e0cc32..d3b014a3f81f 100644
--- a/pkgs/development/python-modules/pygitguardian/default.nix
+++ b/pkgs/development/python-modules/pygitguardian/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pygitguardian";
-  version = "1.17.0";
+  version = "1.18.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "GitGuardian";
     repo = "py-gitguardian";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+L0rF5wy4iL/6nPdLSXwYazxsobH2G3pCATrqYe9B6U=";
+    hash = "sha256-4qMcBtelLiqLXKV8YIw9M6e97Nbo/K8UpsKoR0W7uKM=";
   };
 
   pythonRelaxDeps = [
@@ -55,6 +55,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests require an API key
+    "test_api_tokens"
     "test_bogus_rate_limit"
     "test_compute_sca_files"
     "test_content_scan_exceptions"
@@ -76,6 +77,7 @@ buildPythonPackage rec {
     "test_sca_scan_all_with_params"
     "test_sca_scan_directory_invalid_tar"
     "test_sca_scan_directory"
+    "test_scan"
     "test_versions_from_headers"
   ];
 
