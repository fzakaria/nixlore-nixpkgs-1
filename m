From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python312Packages.netbox-attachments: fix
Date: Fri, 20 Jun 2025 07:40:12 +0000
Message-ID: <418357.patch.7c8f8c6a6554@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/7c8f8c6a6554e381ea4fb5501c4ea6e4700e402e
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
