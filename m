From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.netbox-qrcode: add missing inputs
Date: Wed, 15 Jan 2025 08:46:02 +0000
Message-ID: <373985.patch.d24593e0424a@nixpkgs.nixlore.dev>
In-Reply-To: <373985@nixpkgs.nixlore.dev>
References: <373985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373985/commits/d24593e0424afe4ba2a32708d0662113772a71e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-qrcode/default.nix     | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-qrcode/default.nix b/pkgs/development/python-modules/netbox-qrcode/default.nix
index d2dacfa5ec84..39b29b9b6fed 100644
--- a/pkgs/development/python-modules/netbox-qrcode/default.nix
+++ b/pkgs/development/python-modules/netbox-qrcode/default.nix
@@ -1,13 +1,15 @@
 {
   lib,
   buildPythonPackage,
+  django,
   fetchFromGitHub,
-  setuptools,
-  wheel,
+  netaddr,
+  netbox,
   pillow,
   qrcode,
-  netbox,
+  setuptools,
 }:
+
 buildPythonPackage rec {
   pname = "netbox-qrcode";
   version = "0.0.15";
@@ -16,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-qrcode";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-gEBOjmX7dcLjiy0u6raAtAaqZUVYsPz3YhupjRRqVDE=";
   };
 
@@ -27,7 +29,11 @@ buildPythonPackage rec {
     pillow
   ];
 
-  nativeCheckInputs = [ netbox ];
+  nativeCheckInputs = [
+    django
+    netaddr
+    netbox
+  ];
 
   preFixup = ''
     export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
