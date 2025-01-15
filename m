From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.priority: cleanup
Date: Wed, 15 Jan 2025 17:29:35 +0000
Message-ID: <374112.patch.84c720f34d7b@nixpkgs.nixlore.dev>
In-Reply-To: <374112@nixpkgs.nixlore.dev>
References: <374112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374112/commits/84c720f34d7bbc607ce80a44bce36e2d56b003c5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/priority/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/priority/default.nix b/pkgs/development/python-modules/priority/default.nix
index 5ba1bd011312..9ab126ec911b 100644
--- a/pkgs/development/python-modules/priority/default.nix
+++ b/pkgs/development/python-modules/priority/default.nix
@@ -5,19 +5,25 @@
   fetchPypi,
   hypothesis,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "priority";
   version = "2.0.0";
-  format = "setuptools";
-  disabled = pythonOlder "3.6.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "c965d54f1b8d0d0b19479db3924c7c36cf672dbf2aec92d43fbdaf4492ba18c0";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   pythonImportsCheck = [ "priority" ];
 
   nativeCheckInputs = [
