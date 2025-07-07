From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.beziers: modernize
Date: Mon, 07 Jul 2025 08:45:09 +0000
Message-ID: <423150.patch.5e40f9bfee56@nixpkgs.nixlore.dev>
In-Reply-To: <423150@nixpkgs.nixlore.dev>
References: <423150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423150/commits/5e40f9bfee56f2c7924a005a422a7b4924cb9ecf
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/beziers/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/beziers/default.nix b/pkgs/development/python-modules/beziers/default.nix
index e0fdaaca9c0a..929ba75ae225 100644
--- a/pkgs/development/python-modules/beziers/default.nix
+++ b/pkgs/development/python-modules/beziers/default.nix
@@ -5,6 +5,7 @@
   dotmap,
   matplotlib,
   pyclipper,
+  setuptools,
   unittestCheckHook,
   gitUpdater,
 }:
@@ -12,9 +13,8 @@
 buildPythonPackage rec {
   pname = "beziers";
   version = "0.6.0";
-  format = "setuptools";
+  pyproject = true;
 
-  # PyPI doesn't have a proper source tarball, fetch from Github instead
   src = fetchFromGitHub {
     owner = "simoncozens";
     repo = "beziers.py";
@@ -22,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-NjmWsRz/NPPwXPbiSaOeKJMrYmSyNTt5ikONyAljgvM=";
   };
 
-  propagatedBuildInputs = [ pyclipper ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyclipper ];
 
   nativeCheckInputs = [
     dotmap
@@ -37,10 +39,10 @@ buildPythonPackage rec {
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = with lib; {
+  meta = {
     description = "Python library for manipulating Bezier curves and paths in fonts";
     homepage = "https://github.com/simoncozens/beziers.py";
-    license = licenses.mit;
-    maintainers = with maintainers; [ danc86 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danc86 ];
   };
 }
