From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python312Packages.celery: add some optdepends
Date: Thu, 03 Apr 2025 21:35:49 +0000
Message-ID: <395862.patch.738b39cb3db7@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/738b39cb3db7193c2cb399723baecbfc11e542ec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are required for tests, and are currently pulled in
mostly via accidental propagation.
---
 .../python-modules/celery/default.nix            | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 3f2b0a1b8653..80af56b68c1c 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  azure-identity,
+  azure-storage-blob,
   billiard,
   buildPythonPackage,
   click-didyoumean,
@@ -8,6 +10,8 @@
   click-repl,
   click,
   fetchPypi,
+  gevent,
+  google-cloud-firestore,
   google-cloud-storage,
   kombu,
   moto,
@@ -15,6 +19,7 @@
   nixosTests,
   pymongo,
   redis,
+  pydantic,
   pytest-celery,
   pytest-click,
   pytest-subtests,
@@ -56,11 +61,20 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    gcs = [ google-cloud-storage ];
+    azureblockblob = [
+      azure-identity
+      azure-storage-blob
+    ];
+    gevent = [ gevent ];
+    gcs = [
+      google-cloud-firestore
+      google-cloud-storage
+    ];
     mongodb = [ pymongo ];
     msgpack = [ msgpack ];
     yaml = [ pyyaml ];
     redis = [ redis ];
+    pydantic = [ pydantic ];
   };
 
   nativeCheckInputs = [
