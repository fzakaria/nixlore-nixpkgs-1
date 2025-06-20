From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] python312Packages.netbox-napalm-plugin: fix
Date: Fri, 20 Jun 2025 07:40:09 +0000
Message-ID: <418357.patch.7923cf583bf5@nixpkgs.nixlore.dev>
In-Reply-To: <418357@nixpkgs.nixlore.dev>
References: <418357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418357/commits/7923cf583bf507f22c2bee912e0b09b1b8d44ba2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-napalm-plugin/default.nix         | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
index d3b03558148e..3b06f9abc9a0 100644
--- a/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
+++ b/pkgs/development/python-modules/netbox-napalm-plugin/default.nix
@@ -6,6 +6,7 @@
   netbox,
   pythonAtLeast,
   napalm,
+  django,
 }:
 buildPythonPackage rec {
   pname = "netbox-napalm-plugin";
@@ -25,7 +26,10 @@ buildPythonPackage rec {
 
   dependencies = [ napalm ];
 
-  nativeCheckInputs = [ netbox ];
+  nativeCheckInputs = [
+    netbox
+    django
+  ];
 
   postPatch = ''
     substituteInPlace pyproject.toml \
