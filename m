From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.psd-tools: switch to pypa builder
Date: Thu, 26 Sep 2024 04:49:36 +0000
Message-ID: <344575.patch.d8f146c8180d@nixpkgs.nixlore.dev>
In-Reply-To: <344575@nixpkgs.nixlore.dev>
References: <344575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344575/commits/d8f146c8180d88259b8b1642cdded34d452dbea5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psd-tools/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index f16aadcb79ac..f59c1a5c329b 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+  setuptools,
   attrs,
   docopt,
   pillow,
@@ -19,7 +20,7 @@
 buildPythonPackage rec {
   pname = "psd-tools";
   version = "1.10.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -34,9 +35,12 @@ buildPythonPackage rec {
     sed -i "/addopts =/d" pyproject.toml
   '';
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    setuptools
+    cython
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aggdraw
     attrs
     docopt
