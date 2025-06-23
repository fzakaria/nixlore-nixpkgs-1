From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.netbox-floorplan-plugin: fix
Date: Mon, 23 Jun 2025 21:15:00 +0000
Message-ID: <419382.patch.cd28da246134@nixpkgs.nixlore.dev>
In-Reply-To: <419382@nixpkgs.nixlore.dev>
References: <419382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419382/commits/cd28da246134d66128e76ce2110aca72226a11e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-floorplan-plugin/default.nix    | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
index 41e9cc5c0d16..a8ede465dbcb 100644
--- a/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
+++ b/pkgs/development/python-modules/netbox-floorplan-plugin/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   netbox,
   pythonAtLeast,
+  django,
+  netaddr,
 }:
 buildPythonPackage rec {
   pname = "netbox-floorplan-plugin";
@@ -22,7 +24,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ netbox ];
+  nativeCheckInputs = [
+    netbox
+    django
+    netaddr
+  ];
 
   preFixup = ''
     export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
