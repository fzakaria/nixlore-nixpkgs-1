From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rpdb: fix build, misc. cleanup
Date: Sat, 01 Feb 2025 21:40:21 +0000
Message-ID: <378658.patch.5f38cea20bad@nixpkgs.nixlore.dev>
In-Reply-To: <378658@nixpkgs.nixlore.dev>
References: <378658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378658/commits/5f38cea20bad9c309cb049f54d3edb344dc026be
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/rpdb/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rpdb/default.nix b/pkgs/development/python-modules/rpdb/default.nix
index c0d751117336..d4e48953aca7 100644
--- a/pkgs/development/python-modules/rpdb/default.nix
+++ b/pkgs/development/python-modules/rpdb/default.nix
@@ -2,21 +2,30 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  poetry-core,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "rpdb";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-g0bw3UmKHDB2ivPTUozf6AhtjAV8n8y1Qwta7DKuFqs=";
   };
 
-  meta = with lib; {
-    description = "pdb wrapper with remote access via tcp socket";
+  build-system = [
+    poetry-core
+  ];
+
+  meta = {
+    description = "PDB wrapper with remote access via TCP socket";
     homepage = "https://github.com/tamentis/rpdb";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
   };
 }
