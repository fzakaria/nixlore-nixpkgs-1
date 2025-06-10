From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kombu: 5.5.3 -> 5.5.4
Date: Tue, 10 Jun 2025 11:16:47 +0000
Message-ID: <415549.patch.b85b32cff495@nixpkgs.nixlore.dev>
In-Reply-To: <415549@nixpkgs.nixlore.dev>
References: <415549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415549/commits/b85b32cff495d6deab18674504819faff78700b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kombu/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kombu/default.nix b/pkgs/development/python-modules/kombu/default.nix
index 31b5effc79de..4b690d59e0f8 100644
--- a/pkgs/development/python-modules/kombu/default.nix
+++ b/pkgs/development/python-modules/kombu/default.nix
@@ -13,6 +13,7 @@
   hypothesis,
   kazoo,
   msgpack,
+  packaging,
   pycurl,
   pymongo,
   #, pyro4
@@ -30,20 +31,21 @@
 
 buildPythonPackage rec {
   pname = "kombu";
-  version = "5.5.3";
+  version = "5.5.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AhoOEfz82bAmDvH7ZAiMDpK+uXbrWcHfyn3dStRWLqI=";
+    hash = "sha256-iGYAFoJ16+rak7iI6DE1L+V4FoNC8NHVgz2Iug2Ec2M=";
   };
 
   build-system = [ setuptools ];
 
   propagatedBuildInputs = [
     amqp
+    packaging
     tzdata
     vine
   ] ++ lib.optionals (pythonOlder "3.10") [ typing-extensions ];
