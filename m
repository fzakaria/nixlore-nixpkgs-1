From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.appthreat-vulnerability-db: 6.4.1 -> 6.4.2
Date: Fri, 11 Jul 2025 12:13:33 +0000
Message-ID: <424304.patch.627e34b58240@nixpkgs.nixlore.dev>
In-Reply-To: <424304@nixpkgs.nixlore.dev>
References: <424304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424304/commits/627e34b58240d6057d51712cc4303bc634b70da8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AppThreat/vulnerability-db/releases/tag/v6.4.2
---
 .../python-modules/appthreat-vulnerability-db/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index cc8dda49389b..bd1859099c43 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -12,7 +12,6 @@
   pydantic,
   pytestCheckHook,
   pytest-cov-stub,
-  pythonOlder,
   rich,
   semver,
   setuptools,
@@ -21,16 +20,14 @@
 
 buildPythonPackage rec {
   pname = "appthreat-vulnerability-db";
-  version = "6.4.1";
+  version = "6.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${version}";
-    hash = "sha256-yPe8AWh2L6KUFPb9rmUSjQ7/iDP77Tw2aTBF2rr8/dY=";
+    hash = "sha256-PmxlcdAUJjLIc0AWsN/oG11ESdsnln3LALsSnjV0yWM=";
   };
 
   pythonRelaxDeps = [
@@ -67,6 +64,7 @@ buildPythonPackage rec {
     # Tests require network access
     "test_bulk_search"
     "test_download_recent"
+    "test_parse_purl"
   ];
 
   pythonImportsCheck = [ "vdb" ];
