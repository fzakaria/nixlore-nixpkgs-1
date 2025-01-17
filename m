From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.netbox-interface-synchronization: fix build
Date: Fri, 17 Jan 2025 20:08:27 +0000
Message-ID: <374621.patch.09187059b20f@nixpkgs.nixlore.dev>
In-Reply-To: <374621@nixpkgs.nixlore.dev>
References: <374621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374621/commits/09187059b20fd24710f66127a5ae2447c9931ca1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6fa9074f313f1d1caf486a6ce954a74eec9d80e)
---
 .../netbox-interface-synchronization/default.nix      | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
index de537ae3fdc2..cb3e55c503f6 100644
--- a/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
+++ b/pkgs/development/python-modules/netbox-interface-synchronization/default.nix
@@ -2,8 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  attrs,
+  django,
+  netaddr,
   netbox,
+  setuptools,
 }:
 buildPythonPackage rec {
   pname = "netbox-interface-synchronization";
@@ -19,6 +22,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  dependencies = [
+    attrs
+    django
+    netaddr
+  ];
+
   # netbox is required for the pythonImportsCheck; plugin does not provide unit tests
   nativeCheckInputs = [ netbox ];
 
