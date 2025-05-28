From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pulsar-client: 3.6.1 -> 3.7.0
Date: Wed, 28 May 2025 20:10:46 +0000
Message-ID: <411870.patch.e7afe8614943@nixpkgs.nixlore.dev>
In-Reply-To: <411870@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870/commits/e7afe86149436536a13865bd7ea338fe4b079be2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/apache/pulsar-client-python/releases/tag/v3.7.0

diff: https://github.com/apache/pulsar-client-python/compare/v3.6.1...v3.7.0
---
 .../python-modules/pulsar-client/default.nix  | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pulsar-client/default.nix b/pkgs/development/python-modules/pulsar-client/default.nix
index c840a160b370..6758e35783be 100644
--- a/pkgs/development/python-modules/pulsar-client/default.nix
+++ b/pkgs/development/python-modules/pulsar-client/default.nix
@@ -24,24 +24,16 @@
   unittestCheckHook,
 }:
 
-let
-  functionDependencies = [
-    grpcio
-    prometheus-client
-    protobuf
-    ratelimit
-  ];
-in
 buildPythonPackage rec {
   pname = "pulsar-client";
-  version = "3.6.1";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "pulsar-client-python";
     tag = "v${version}";
-    hash = "sha256-KdPLp0BmZnobU4F6tuMj2DY/ya4QHeGcM/eEAivoXNI=";
+    hash = "sha256-M8Y72VgtPdM80AO9jRyyyOFW6wQ7dbKH33alLWcTLV8=";
   };
 
   build-system = [
@@ -66,20 +58,21 @@ buildPythonPackage rec {
 
   dependencies = [ certifi ];
 
-  pythonRemoveDeps = [
-    # not avalilable in nixpkgs
-    "apache-bookkeeper-client"
-  ];
-
   optional-dependencies = {
-    functions = functionDependencies;
+    functions = [
+      # apache-bookkeeper-client
+      grpcio
+      prometheus-client
+      protobuf
+      ratelimit
+    ];
     avro = [ fastavro ];
-    all = functionDependencies ++ [ fastavro ];
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
   };
 
   nativeCheckInputs = [
     unittestCheckHook
-  ] ++ lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
+  ] ++ optional-dependencies.all;
 
   unittestFlagsArray = [
     "-s"
