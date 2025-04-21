From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.dbt-common: 1.14.0 -> 1.22.0
Date: Mon, 21 Apr 2025 13:11:25 +0000
Message-ID: <400528.patch.32694b668216@nixpkgs.nixlore.dev>
In-Reply-To: <400528@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528/commits/32694b6682166c87229b7bd66c49db45908d8957
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dbt-labs/dbt-common/compare/965ad815f0dd546678d2595a3010d81f344f8b73...965ad815f0dd546678d2595a3010d81f344f8b73

Changelog: https://github.com/dbt-labs/dbt-common/blob/1.22.0/CHANGELOG.md
---
 .../python-modules/dbt-common/default.nix     | 23 ++++++++-----------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 1ee4ca70b6c6..334c2bd37b55 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -1,8 +1,7 @@
 {
   lib,
-  fetchFromGitHub,
   buildPythonPackage,
-  pythonOlder,
+  fetchPypi,
 
   # build-system
   hatchling,
@@ -29,19 +28,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-common";
-  version = "1.14.0";
+  version = "1.22.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "dbt-labs";
-    repo = "dbt-common";
-    # Unfortunately, upstream doesn't tag commits on GitHub, and the pypi source
-    # doesn't include tests. TODO: Write an update script that will detect the
-    # version from `dbt_common/__about__.py`.
-    rev = "965ad815f0dd546678d2595a3010d81f344f8b73";
-    hash = "sha256-63gWkETi52uOrO0FTPwM831UHECqcyCtb7wVHQuujnc=";
+  # No tags on GitHub
+  src = fetchPypi {
+    pname = "dbt_common";
+    inherit version;
+    hash = "sha256-6cdTMVCCB6SNEUsQtzKUBnKuJgwfttl7o2+zBp8Fu5g=";
   };
 
   build-system = [ hatchling ];
@@ -82,6 +76,9 @@ buildPythonPackage rec {
     "test_extra_dict_on_event"
   ];
 
+  # No tests in the pypi archive
+  doCheck = false;
+
   pythonImportsCheck = [ "dbt_common" ];
 
   meta = {
