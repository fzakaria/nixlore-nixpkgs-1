From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datadog: 0.51.0 -> 0.52.0
Date: Wed, 09 Jul 2025 17:25:02 +0000
Message-ID: <423845.patch.75ae028029f3@nixpkgs.nixlore.dev>
In-Reply-To: <423845@nixpkgs.nixlore.dev>
References: <423845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423845/commits/75ae028029f36bc280369c6c6ad5411560693900
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/DataDog/datadogpy/releases/tag/v0.52.0
diff: https://github.com/DataDog/datadogpy/compare/v0.51.0...v0.52.0
---
 .../development/python-modules/datadog/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index b00cb9405d3a..b2a6b3d967fd 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenvNoCC,
   buildPythonPackage,
   fetchFromGitHub,
   pythonAtLeast,
@@ -22,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "datadog";
-  version = "0.51.0";
+  version = "0.52.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "datadogpy";
     tag = "v${version}";
-    hash = "sha256-DIuKawqOzth8XYF+M3fYm2kMeo3UbfS34/Qa4Y9V1h8=";
+    hash = "sha256-CmSUbqctElk9sCyQAL+SKqJBpT1vlpmp6mEX6HWN8Po=";
   };
 
   build-system = [ hatchling ];
@@ -65,10 +66,17 @@ buildPythonPackage rec {
       "test_timed"
       "test_timed_in_ms"
       "test_timed_start_stop_calls"
+
+      # OSError: AF_UNIX path too long
+      "test_socket_connection"
     ]
     ++ lib.optionals (pythonAtLeast "3.13") [
       # https://github.com/DataDog/datadogpy/issues/880
       "test_timed_coroutine"
+    ]
+    ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+      # PermissionError: [Errno 1] Operation not permitted
+      "test_dedicated_uds_telemetry_dest"
     ];
 
   pythonImportsCheck = [ "datadog" ];
@@ -76,7 +84,7 @@ buildPythonPackage rec {
   meta = {
     description = "Datadog Python library";
     homepage = "https://github.com/DataDog/datadogpy";
-    changelog = "https://github.com/DataDog/datadogpy/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/DataDog/datadogpy/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.sarahec ];
   };
