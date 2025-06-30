From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.ruamel-yaml: build from source
Date: Mon, 30 Jun 2025 18:35:18 +0000
Message-ID: <421313.patch.62dd744ed211@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313/commits/62dd744ed2118c258b08673930c7f04f925f2632
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-yaml/default.nix            | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ruamel-yaml/default.nix b/pkgs/development/python-modules/ruamel-yaml/default.nix
index 3d10ccd8a2cf..217704466b29 100644
--- a/pkgs/development/python-modules/ruamel-yaml/default.nix
+++ b/pkgs/development/python-modules/ruamel-yaml/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchhg,
   setuptools,
   ruamel-base,
   ruamel-yaml-clib,
@@ -13,10 +13,11 @@ buildPythonPackage rec {
   version = "0.18.10";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "ruamel.yaml";
-    inherit version;
-    hash = "sha256-IMhqsprCFT+ApCjhJUqK32htM4PfBEkFFMo7eaNi21g=";
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/ruamel-yaml/code";
+    # tag = version;
+    rev = version;
+    hash = "sha256-bO+UMnIKZHz1+cPrrnhyzowUCLFsWV/OHaGmfipYt7c=";
   };
 
   patches = [
