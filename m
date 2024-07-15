From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.pyindego: 3.1.1 -> 3.2.1
Date: Mon, 15 Jul 2024 21:57:18 +0000
Message-ID: <327487.patch.5afbc8074215@nixpkgs.nixlore.dev>
In-Reply-To: <327487@nixpkgs.nixlore.dev>
References: <327487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327487/commits/5afbc8074215c086acbc251070476eeb27009a57
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sander1988/pyIndego/releases/tag/3.2.0
https://github.com/sander1988/pyIndego/releases/tag/3.2.1
---
 .../python-modules/pyindego/default.nix         | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyindego/default.nix b/pkgs/development/python-modules/pyindego/default.nix
index 98e5e3ba6ee6..2f2ceb9d59a1 100644
--- a/pkgs/development/python-modules/pyindego/default.nix
+++ b/pkgs/development/python-modules/pyindego/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
@@ -20,15 +20,20 @@
 
 buildPythonPackage rec {
   pname = "pyindego";
-  version = "3.1.1";
+  version = "3.2.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "pyIndego";
-    inherit version;
-    hash = "sha256-lRDi6qYMaPI8SiSNe0vzlKb92axujt44aei8opNPDug=";
+  src = fetchFromGitHub {
+    owner = "jm-73";
+    repo = "pyIndego";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wPQocacWwWjEH4boMZ33aW/NPvdD6LSmMTFXGwBwwq8=";
   };
 
+  postPatch = ''
+    sed -i "/addopts/d" pytest.ini
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
