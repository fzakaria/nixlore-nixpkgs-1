From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.netbox-topology-views: fix
Date: Fri, 27 Jun 2025 21:36:13 +0000
Message-ID: <420639.patch.2f9bde0ce32b@nixpkgs.nixlore.dev>
In-Reply-To: <420639@nixpkgs.nixlore.dev>
References: <420639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420639/commits/2f9bde0ce32bdef964767d4bd35840420f9efe7c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86d9cfd59885ee9aef42296b9fdad1e0a1a410de)
---
 .../python-modules/netbox-topology-views/default.nix      | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-topology-views/default.nix b/pkgs/development/python-modules/netbox-topology-views/default.nix
index d1a08a5735ee..8617b16d559c 100644
--- a/pkgs/development/python-modules/netbox-topology-views/default.nix
+++ b/pkgs/development/python-modules/netbox-topology-views/default.nix
@@ -5,6 +5,8 @@
   setuptools,
   netbox,
   pythonAtLeast,
+  django,
+  netaddr,
 }:
 buildPythonPackage rec {
   pname = "netbox-topology-views";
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
