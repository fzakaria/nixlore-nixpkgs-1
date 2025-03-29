From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotlicffi: modernize
Date: Sat, 29 Mar 2025 18:12:49 +0000
Message-ID: <394394.patch.975853921cf0@nixpkgs.nixlore.dev>
In-Reply-To: <394394@nixpkgs.nixlore.dev>
References: <394394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394394/commits/975853921cf0a9d44351c1e6ed9b27db213eef13
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/brotlicffi/default.nix     | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 53c0280b56b3..c909672dabea 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -4,35 +4,48 @@
   buildPythonPackage,
   pythonOlder,
   cffi,
+  # overriden as pkgs.brotli
   brotli,
+  setuptools,
+  pytestCheckHook,
+  hypothesis,
 }:
 
 buildPythonPackage rec {
   pname = "brotlicffi";
   version = "1.1.0.0";
-  format = "setuptools";
+  pyproject = true;
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "python-hyper";
-    repo = pname;
+    repo = "brotlicffi";
     rev = "v${version}";
     sha256 = "sha256-oW4y1WBJ7+4XwNwwSSR0qUqN03cZYXUYQ6EAwce9dzI=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ brotli ];
 
   propagatedNativeBuildInputs = [ cffi ];
 
-  propagatedBuildInputs = [ cffi ];
+  dependencies = [ cffi ];
 
   preBuild = ''
     export USE_SHARED_BROTLI=1
   '';
 
-  # Test data is not available, only when using libbrotli git checkout
+  nativeCheckInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+
+  # Test data is only available from libbrotli git checkout, not brotli.src
   doCheck = false;
 
+  pytestFlagsArray = [ "test/" ];
+
   pythonImportsCheck = [ "brotlicffi" ];
 
   meta = with lib; {
