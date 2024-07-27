From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openstackclient: add passthru.tests.version
Date: Sat, 27 Jul 2024 17:48:33 +0000
Message-ID: <330474.patch.a1e38ef32c8f@nixpkgs.nixlore.dev>
In-Reply-To: <330474@nixpkgs.nixlore.dev>
References: <330474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330474/commits/a1e38ef32c8f315f143bb7f80c8ecc13eb839b21
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-openstackclient/default.nix        | 26 ++++++++++++-------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index 7460aab4dbbc..e3dd953e93b0 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -14,11 +14,13 @@
   python-keystoneclient,
   python-manilaclient,
   python-novaclient,
+  python-openstackclient,
   requests-mock,
   setuptools,
   sphinxHook,
   sphinxcontrib-apidoc,
   stestr,
+  testers,
 }:
 
 buildPythonPackage rec {
@@ -62,15 +64,21 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "openstackclient" ];
 
-  passthru.optional-dependencies = {
-    # See https://github.com/openstack/python-openstackclient/blob/master/doc/source/contributor/plugins.rst
-    cli-plugins = [
-      python-barbicanclient
-      python-designateclient
-      python-heatclient
-      python-ironicclient
-      python-manilaclient
-    ];
+  passthru = {
+    optional-dependencies = {
+      # See https://github.com/openstack/python-openstackclient/blob/master/doc/source/contributor/plugins.rst
+      cli-plugins = [
+        python-barbicanclient
+        python-designateclient
+        python-heatclient
+        python-ironicclient
+        python-manilaclient
+      ];
+    };
+    tests.version = testers.testVersion {
+      package = python-openstackclient;
+      command = "openstack --version";
+    };
   };
 
   meta = with lib; {
