From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.netbox-attachments: fix
Date: Fri, 27 Jun 2025 21:36:17 +0000
Message-ID: <420639.patch.a958cd644031@nixpkgs.nixlore.dev>
In-Reply-To: <420639@nixpkgs.nixlore.dev>
References: <420639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420639/commits/a958cd644031b5c0f3db77b2356ee5cf4eb2cf97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcc7e04c6970b79b654b0ac23acd866936381720)
---
 .../python-modules/netbox-attachments/default.nix         | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-attachments/default.nix b/pkgs/development/python-modules/netbox-attachments/default.nix
index c998030161e4..88fbf9a619ba 100644
--- a/pkgs/development/python-modules/netbox-attachments/default.nix
+++ b/pkgs/development/python-modules/netbox-attachments/default.nix
@@ -5,6 +5,8 @@
   fetchFromGitHub,
   setuptools,
   netbox,
+  django,
+  netaddr,
 }:
 buildPythonPackage rec {
   pname = "netbox-attachments";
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
