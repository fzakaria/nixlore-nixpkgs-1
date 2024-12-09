From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.fontpens: 0.2.4 -> 0.3.0
Date: Mon, 09 Dec 2024 13:38:59 +0000
Message-ID: <363578.patch.cc07d62bc20a@nixpkgs.nixlore.dev>
In-Reply-To: <363578@nixpkgs.nixlore.dev>
References: <363578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363578/commits/cc07d62bc20ac9104c3130072475dcdaf95338cd
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fontpens/default.nix       | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fontpens/default.nix b/pkgs/development/python-modules/fontpens/default.nix
index f7cd8e7de47d..4267c7235127 100644
--- a/pkgs/development/python-modules/fontpens/default.nix
+++ b/pkgs/development/python-modules/fontpens/default.nix
@@ -1,22 +1,26 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fonttools,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "fontpens";
-  version = "0.2.4";
+  version = "0.3.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    pname = "fontPens";
-    inherit version;
-    sha256 = "1za15dzsnymq6d9x7xdfqwgw4a3003wj75fn2crhyidkfd2s3nd6";
-    extension = "zip";
+  src = fetchFromGitHub {
+    owner = "robotools";
+    repo = pname;
+    tag = "v${version}";
+    sha256 = "13msj0s7mg45klzbnd2w4f4ljb16bp9m0s872s6hczn0j7jmyz11";
   };
 
-  propagatedBuildInputs = [ fonttools ];
+  build-system = [ setuptools ];
+
+  dependencies = [ fonttools ];
 
   # can't run normal tests due to circular dependency with fontParts
   doCheck = false;
