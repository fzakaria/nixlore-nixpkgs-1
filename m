From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.netbox-reorder-rack: 1.1.2 -> 1.1.3
Date: Fri, 22 Nov 2024 23:24:21 +0000
Message-ID: <358274.patch.75621e67f950@nixpkgs.nixlore.dev>
In-Reply-To: <358274@nixpkgs.nixlore.dev>
References: <358274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358274/commits/75621e67f950af748a595d8a04748e6d7c9690a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/netbox-reorder-rack/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/netbox-reorder-rack/default.nix b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
index 27dd562480d2..27d63df398a2 100644
--- a/pkgs/development/python-modules/netbox-reorder-rack/default.nix
+++ b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "netbox-reorder-rack";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-reorder-rack";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0572pj1OA08Zxl4vhMmFHvQA/K24hG/GhKEbo+hbW5Q=";
+    hash = "sha256-G1WGmEsKfz9HT6D6cCWJADm7pFaIV/jKYkYudEmUWJk=";
   };
 
   build-system = [
@@ -32,10 +32,10 @@ buildPythonPackage rec {
   dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
   pythonImportsCheck = [ "netbox_reorder_rack" ];
 
-  meta = with lib; {
+  meta = {
     description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
-    homepage = "https://github.com/minitriga/netbox-reorder-rack/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ minijackson ];
+    homepage = "https://github.com/netbox-community/netbox-reorder-rack";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ minijackson ];
   };
 }
