From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.aiokafka: refactor
Date: Fri, 19 Jul 2024 05:05:28 +0000
Message-ID: <328348.patch.45c1cd7888f2@nixpkgs.nixlore.dev>
In-Reply-To: <328348@nixpkgs.nixlore.dev>
References: <328348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328348/commits/45c1cd7888f253b1dfe4d707c682df8161f1d40b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiokafka/compare/refs/tags/v0.10.0...v0.11.0

Changelog: https://github.com/aio-libs/aiokafka/releases/tag/v0.11.0
---
 .../python-modules/aiokafka/default.nix       | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/aiokafka/default.nix b/pkgs/development/python-modules/aiokafka/default.nix
index 6044c069609b..c44bf8e44468 100644
--- a/pkgs/development/python-modules/aiokafka/default.nix
+++ b/pkgs/development/python-modules/aiokafka/default.nix
@@ -2,17 +2,15 @@
   lib,
   async-timeout,
   buildPythonPackage,
+  cramjam,
   cython,
   fetchFromGitHub,
   gssapi,
-  kafka-python,
-  lz4,
   packaging,
-  python-snappy,
   pythonOlder,
   setuptools,
+  typing-extensions,
   zlib,
-  zstandard,
 }:
 
 buildPythonPackage rec {
@@ -20,7 +18,7 @@ buildPythonPackage rec {
   version = "0.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "aio-libs";
@@ -38,15 +36,19 @@ buildPythonPackage rec {
 
   dependencies = [
     async-timeout
-    kafka-python
     packaging
+    typing-extensions
   ];
 
   optional-dependencies = {
-    snappy = [ python-snappy ];
-    lz4 = [ lz4 ];
-    zstd = [ zstandard ];
+    snappy = [ cramjam ];
+    lz4 = [ cramjam ];
+    zstd = [ cramjam ];
     gssapi = [ gssapi ];
+    all = [
+      cramjam
+      gssapi
+    ];
   };
 
   # Checks require running Kafka server
