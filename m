From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.os-client-config: fix build with openstacksdk 4.5.0, update meta
Date: Sun, 13 Apr 2025 12:03:47 +0000
Message-ID: <398339.patch.d70231ac4b19@nixpkgs.nixlore.dev>
In-Reply-To: <398339@nixpkgs.nixlore.dev>
References: <398339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398339/commits/d70231ac4b19e5509d65542c1e58865c98f32fa2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/os-client-config/default.nix     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/os-client-config/default.nix b/pkgs/development/python-modules/os-client-config/default.nix
index e06fa9be9f4b..820ee9222dbc 100644
--- a/pkgs/development/python-modules/os-client-config/default.nix
+++ b/pkgs/development/python-modules/os-client-config/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   fetchPypi,
   fixtures,
   hacking,
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-q8OKNR+MAG009+5fP2SN5ePs9kVcxdds/YidKRzfP04=";
   };
 
+  patches = [
+    # Fix compatibility with openstacksdk 4.5.0
+    (fetchpatch {
+      url = "https://github.com/openstack/os-client-config/commit/46bc2deb4c6762dc1dd674686283eb3fa4c1d5e6.patch";
+      hash = "sha256-wZdwCbgrRg0mxs542zjWAlXn0PzCotlbZaEyinYKwb4=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -54,8 +63,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "os_client_config" ];
 
   meta = with lib; {
-    homepage = "https://opendev.org/openstack/os-client-config";
-    description = "Collect client configuration for using OpenStack in consistent and comprehensive manner";
+    description = "Unified config handling for client libraries and programs";
+    homepage = "https://github.com/openstack/os-client-config";
     license = licenses.asl20;
     maintainers = teams.openstack.members;
   };
