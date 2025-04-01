From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.kombu: 5.4.2 -> 5.5.2
Date: Tue, 01 Apr 2025 12:02:42 +0000
Message-ID: <395156.patch.69068aa2529d@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/69068aa2529db0f25960f37a0a371f55e396f140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/celery/kombu/blob/v5.5.2/Changelog.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/kombu/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kombu/default.nix b/pkgs/development/python-modules/kombu/default.nix
index 77f6eaa6e6fe..fb359bca4595 100644
--- a/pkgs/development/python-modules/kombu/default.nix
+++ b/pkgs/development/python-modules/kombu/default.nix
@@ -8,6 +8,8 @@
   buildPythonPackage,
   confluent-kafka,
   fetchPypi,
+  google-cloud-pubsub,
+  google-cloud-monitoring,
   hypothesis,
   kazoo,
   msgpack,
@@ -28,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "kombu";
-  version = "5.4.2";
+  version = "5.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7vVy3S/Z/GFLN1gOPK6v3Vr0bB7/Mef7qJE4zbQG8s8=";
+    hash = "sha256-LdJ+yE/YQ6Tgpxh0JDE/h1FLNEgSy5jCXa3a+7an/w4=";
   };
 
   build-system = [ setuptools ];
@@ -64,6 +66,10 @@ buildPythonPackage rec {
     ];
     azureservicebus = [ azure-servicebus ];
     confluentkafka = [ confluent-kafka ];
+    gcpubsub = [
+      google-cloud-pubsub
+      google-cloud-monitoring
+    ];
     # pyro4 doesn't support Python 3.11
     #pyro = [
     #  pyro4
