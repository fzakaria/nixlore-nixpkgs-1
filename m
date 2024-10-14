From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.scales: modernize; adopt
Date: Mon, 14 Oct 2024 16:04:52 +0000
Message-ID: <348559.patch.6305fa4849e5@nixpkgs.nixlore.dev>
In-Reply-To: <348559@nixpkgs.nixlore.dev>
References: <348559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348559/commits/6305fa4849e5a2d9dbee71b46f7bb2253908ee75
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/scales/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/scales/default.nix b/pkgs/development/python-modules/scales/default.nix
index c620c23119f1..e258bdf045f2 100644
--- a/pkgs/development/python-modules/scales/default.nix
+++ b/pkgs/development/python-modules/scales/default.nix
@@ -5,16 +5,17 @@
   pytestCheckHook,
   fetchpatch2,
   six,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "scales";
   version = "1.0.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8b6930f7d4bf115192290b44c757af5e254e3fcfcb75ff9a51f5c96a404e2753";
+    hash = "sha256-i2kw99S/EVGSKQtEx1evXiVOP8/Ldf+aUfXJakBOJ1M=";
   };
 
   patches = [
@@ -33,12 +34,16 @@ buildPythonPackage rec {
     done;
   '';
 
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
+
   nativeCheckInputs = [ pytestCheckHook ];
-  propagatedBuildInputs = [ six ];
 
-  meta = with lib; {
+  meta = {
     description = "Stats for Python processes";
     homepage = "https://www.github.com/Cue/scales";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pyrox0 ];
   };
 }
