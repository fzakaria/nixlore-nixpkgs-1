From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.osc-lib: 2.8.0 -> 3.1.0
Date: Mon, 12 Aug 2024 22:01:24 +0000
Message-ID: <334247.patch.913a7502c076@nixpkgs.nixlore.dev>
In-Reply-To: <334247@nixpkgs.nixlore.dev>
References: <334247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334247/commits/913a7502c0769be033c8d758c795a5a9fbc9d18f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/osc-lib/compare/2.8.0...3.1.0
---
 .../python-modules/osc-lib/default.nix        | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index 7e03de25fabf..db1ecc6d51d2 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -7,34 +7,41 @@
   oslo-utils,
   openstacksdk,
   pbr,
+  pythonOlder,
   requests-mock,
-  simplejson,
+  setuptools,
+  requests,
   stestr,
 }:
 
 buildPythonPackage rec {
   pname = "osc-lib";
-  version = "2.8.0";
-  format = "setuptools";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "osc-lib";
     rev = version;
-    hash = "sha256-ijL/m9BTAgDUjqy77nkl3rDppeUPBycmEqlL6uMruIA=";
+    hash = "sha256-DDjWM4hjHPXYDeAJ6FDZZPzi65DG1rJ3efs8MouX1WY=";
   };
 
   # fake version to make pbr.packaging happy and not reject it...
   PBR_VERSION = version;
 
-  nativeBuildInputs = [ pbr ];
+  build-system = [
+    pbr
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     cliff
     openstacksdk
     oslo-i18n
     oslo-utils
-    simplejson
+    requests
   ];
 
   nativeCheckInputs = [
