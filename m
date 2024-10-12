From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/58] python312Packages.flow-record: 3.15 -> 3.17
Date: Sat, 12 Oct 2024 17:24:41 +0000
Message-ID: <348119.patch.921f26853b98@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/921f26853b9866cca9c9aafc3091257764e20719
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fox-it/flow.record/releases/tag/3.17
---
 .../python-modules/flow-record/default.nix    | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flow-record/default.nix b/pkgs/development/python-modules/flow-record/default.nix
index b92660587549..268c7387502b 100644
--- a/pkgs/development/python-modules/flow-record/default.nix
+++ b/pkgs/development/python-modules/flow-record/default.nix
@@ -1,30 +1,35 @@
 {
   lib,
   buildPythonPackage,
+  duckdb,
+  elastic-transport,
   elasticsearch,
   fastavro,
   fetchFromGitHub,
+  httpx,
   lz4,
+  maxminddb,
   msgpack,
   pytest7CheckHook,
   pythonOlder,
-  setuptools,
+  pytz,
   setuptools-scm,
+  setuptools,
   zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "flow-record";
-  version = "3.15";
+  version = "3.17";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "flow.record";
     rev = "refs/tags/${version}";
-    hash = "sha256-j5N66p7feB9Ae+Fu5RhVzh8XCHiq55jJMg0Fe+C6Jvg=";
+    hash = "sha256-fFP2bdO4wTR9Y+9no3FabtVmLicTD76Jw5aWDMPOB0w=";
   };
 
   build-system = [
@@ -39,11 +44,18 @@ buildPythonPackage rec {
       lz4
       zstandard
     ];
+    duckdb = [
+      duckdb
+      pytz
+    ];
     elastic = [ elasticsearch ];
+    geoip = [ maxminddb ];
     avro = [ fastavro ] ++ fastavro.optional-dependencies.snappy;
+    splunk = [ httpx ];
   };
 
   nativeCheckInputs = [
+    elastic-transport
     pytest7CheckHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
