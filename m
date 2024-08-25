From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python311Packages.oslo-utils: 7.2.0 -> 7.3.0
Date: Sun, 25 Aug 2024 10:57:52 +0000
Message-ID: <337223.patch.1e06b691107e@nixpkgs.nixlore.dev>
In-Reply-To: <337223@nixpkgs.nixlore.dev>
References: <337223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337223/commits/1e06b691107e3d1c7e9fe7a50580ce07d54c8bcb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/oslo.utils/compare/7.2.0...7.3.0
---
 pkgs/development/python-modules/oslo-utils/default.nix | 6 ++++--
 pkgs/top-level/python-packages.nix                     | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-utils/default.nix b/pkgs/development/python-modules/oslo-utils/default.nix
index d5573a7db850..dab2af567be3 100644
--- a/pkgs/development/python-modules/oslo-utils/default.nix
+++ b/pkgs/development/python-modules/oslo-utils/default.nix
@@ -15,6 +15,7 @@
   pbr,
   pyparsing,
   pytz,
+  qemu,
   setuptools,
   stestr,
   testscenarios,
@@ -26,13 +27,13 @@
 
 buildPythonPackage rec {
   pname = "oslo-utils";
-  version = "7.2.0";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "oslo.utils";
     inherit version;
-    hash = "sha256-lPgFM5GjNQLatNhEZUAyYsoZ/9jP0poaXqPIqmIO9hA=";
+    hash = "sha256-WaXT5Oe7x42AHM68K4I+QptiTBK7bjtudvccKfK/Id8=";
   };
 
   postPatch = ''
@@ -63,6 +64,7 @@ buildPythonPackage rec {
     eventlet
     fixtures
     oslotest
+    qemu
     stestr
     testscenarios
     pyyaml
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fca1b3036eb..adf16544281c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9747,7 +9747,9 @@ self: super: with self; {
 
   oslo-serialization = callPackage ../development/python-modules/oslo-serialization { };
 
-  oslo-utils = callPackage ../development/python-modules/oslo-utils { };
+  oslo-utils = callPackage ../development/python-modules/oslo-utils {
+    qemu = pkgs.qemu;
+  };
 
   oslotest = callPackage ../development/python-modules/oslotest { };
 
