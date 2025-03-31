From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bindep: 2.12.0 -> 2.13.0
Date: Mon, 31 Mar 2025 22:35:26 +0000
Message-ID: <395030.patch.d95fea4f03bb@nixpkgs.nixlore.dev>
In-Reply-To: <395030@nixpkgs.nixlore.dev>
References: <395030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395030/commits/d95fea4f03bb62306a157fa5677db97d3a36650c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bindep/default.nix         | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/bindep/default.nix b/pkgs/development/python-modules/bindep/default.nix
index 99eca088b2ab..b1f9decb95e2 100644
--- a/pkgs/development/python-modules/bindep/default.nix
+++ b/pkgs/development/python-modules/bindep/default.nix
@@ -3,27 +3,29 @@
   buildPythonPackage,
   distro,
   fetchPypi,
+  fixtures,
+  libredirect,
   packaging,
   parsley,
   pbr,
-  setuptools,
+  pytestCheckHook,
+  testtools,
 }:
 
 buildPythonPackage rec {
   pname = "bindep";
-  version = "2.12.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wGtR5tC6OWWq2PPCXwpXS+D4AboHyxp4SV2olUZ952A=";
+    hash = "sha256-33VkdT5YMDO7ETM4FQ13JUAUW00YmkgB7FaiW17eUFA=";
   };
 
   env.PBR_VERSION = version;
 
   build-system = [
     pbr
-    setuptools
   ];
 
   dependencies = [
@@ -33,8 +35,21 @@ buildPythonPackage rec {
     distro
   ];
 
-  # Checks moved to 'passthru.tests' to workaround infinite recursion
-  doCheck = false;
+  nativeCheckInputs = [
+    fixtures
+    libredirect.hook
+    pytestCheckHook
+    testtools
+  ];
+
+  preCheck = ''
+    echo "ID=nixos
+    " > os-release
+    export NIX_REDIRECTS=/etc/os-release=$(realpath os-release)
+    export PATH=$PATH:$out/bin
+  '';
+
+  pytestFlagsArray = [ "-s" ];
 
   pythonImportsCheck = [ "bindep" ];
 
