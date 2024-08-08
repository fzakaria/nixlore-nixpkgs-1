From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bundlewrap: 4.19.0 -> 4.20.0
Date: Thu, 08 Aug 2024 02:22:37 +0000
Message-ID: <333134.patch.b8115c2d0394@nixpkgs.nixlore.dev>
In-Reply-To: <333134@nixpkgs.nixlore.dev>
References: <333134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333134/commits/b8115c2d0394a73a6e28aa4929bd43494ff5c604
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bundlewrap/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index 35790227d5e5..1a1f03dea288 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -18,8 +18,8 @@
 
 buildPythonPackage rec {
   pname = "bundlewrap";
-  version = "4.19.0";
-  format = "setuptools";
+  version = "4.20.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -27,11 +27,11 @@ buildPythonPackage rec {
     owner = "bundlewrap";
     repo = "bundlewrap";
     rev = "refs/tags/${version}";
-    hash = "sha256-sNdtJRpP54xlkYis4whoGiJJ/Tjnrs4TW6EO3eAMBAo=";
+    hash = "sha256-GoMOEPZb7efFoZn7D2y1XO4XtP9z+1EmakLvSxcCT8I=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+  dependencies = [
     setuptools
     cryptography
     jinja2
