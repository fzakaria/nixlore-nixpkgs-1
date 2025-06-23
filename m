From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.netbox-attachments: fix
Date: Mon, 23 Jun 2025 21:15:02 +0000
Message-ID: <419382.patch.fcc7e04c6970@nixpkgs.nixlore.dev>
In-Reply-To: <419382@nixpkgs.nixlore.dev>
References: <419382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419382/commits/fcc7e04c6970b79b654b0ac23acd866936381720
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
