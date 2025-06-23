From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.netbox-napalm-plugin: fix
Date: Mon, 23 Jun 2025 21:14:59 +0000
Message-ID: <419382.patch.3b51de60e993@nixpkgs.nixlore.dev>
In-Reply-To: <419382@nixpkgs.nixlore.dev>
References: <419382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419382/commits/3b51de60e99300e67722f21b15f9917d3bf8f9c3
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
