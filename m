From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.netbox-contract: fix
Date: Mon, 23 Jun 2025 21:15:01 +0000
Message-ID: <419382.patch.a0cf5b7d10e8@nixpkgs.nixlore.dev>
In-Reply-To: <419382@nixpkgs.nixlore.dev>
References: <419382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419382/commits/a0cf5b7d10e8d3eb4f1ac5d108b69949a3f00e10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netbox-contract/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/netbox-contract/default.nix b/pkgs/development/python-modules/netbox-contract/default.nix
index 852ece1fc516..4ce0be97692b 100644
--- a/pkgs/development/python-modules/netbox-contract/default.nix
+++ b/pkgs/development/python-modules/netbox-contract/default.nix
@@ -7,6 +7,7 @@
   python-dateutil,
   drf-yasg,
   netbox,
+  netaddr,
 }:
 buildPythonPackage rec {
   pname = "netbox-contract";
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   # running tests requires initialized django project
   nativeCheckInputs = [
     netbox
+    netaddr
   ];
 
   preFixup = ''
