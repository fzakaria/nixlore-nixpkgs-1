From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ovh: 1.1.2 -> 1.2.0
Date: Tue, 03 Sep 2024 16:44:05 +0000
Message-ID: <339291.patch.dc89da7c161c@nixpkgs.nixlore.dev>
In-Reply-To: <339291@nixpkgs.nixlore.dev>
References: <339291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339291/commits/dc89da7c161cdf0caa9ec90d8d0716df48dd686d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ovh/python-ovh/blob/v1.2.0/CHANGELOG.md
---
 .../python-modules/ovh/default.nix            | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ovh/default.nix b/pkgs/development/python-modules/ovh/default.nix
index f1cfb0536739..f32ebc23797a 100644
--- a/pkgs/development/python-modules/ovh/default.nix
+++ b/pkgs/development/python-modules/ovh/default.nix
@@ -5,21 +5,28 @@
   pytestCheckHook,
   pythonOlder,
   requests,
+  requests-oauthlib,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "ovh";
-  version = "1.1.2";
-  format = "setuptools";
+  version = "1.2.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Yarx6ymS/Vr4Gbpa3Qgmbp7eLgAkUeOhYGpMNn3aoE8=";
+    hash = "sha256-0xHwjsF7YsxhIWs9rPA+6J+VodqQNqWV2sKfydeYuCc=";
   };
 
-  propagatedBuildInputs = [ requests ];
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    requests-oauthlib
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -32,6 +39,11 @@ buildPythonPackage rec {
     "test_config_from_invalid_ini_file"
     "test_config_from_only_one_file"
     "test_endpoints"
+    # Tests require API key
+    "test_config_oauth2"
+    "test_config_invalid_both"
+    "test_config_invalid_oauth2"
+    "test_config_incompatible_oauth2"
   ];
 
   meta = with lib; {
