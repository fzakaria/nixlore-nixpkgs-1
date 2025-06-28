From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.clldutils: 3.21.0 -> 3.24.2
Date: Sat, 28 Jun 2025 09:52:38 +0000
Message-ID: <420728.patch.5293ede2b611@nixpkgs.nixlore.dev>
In-Reply-To: <420728@nixpkgs.nixlore.dev>
References: <420728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420728/commits/5293ede2b611cfe21599928934b2a1932b8542f7
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clldutils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index 70800b121f5b..1bd3336cca43 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -4,11 +4,11 @@
   buildPythonPackage,
   colorlog,
   fetchFromGitHub,
+  bibtexparser_2,
   git,
   lxml,
   markdown,
   markupsafe,
-  mock,
   postgresql,
   pylatexenc,
   pytest-cov-stub,
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "clldutils";
-  version = "3.21.0";
+  version = "3.24.2";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -30,13 +30,14 @@ buildPythonPackage rec {
     owner = "clld";
     repo = "clldutils";
     rev = "v${version}";
-    hash = "sha256-OD+WJ9JuYZb/oXDgVqL4i5YlcVEt0+swq0SB3cutyRo=";
+    hash = "sha256-xIs6Lq9iDdcM3j51F27x408oUldvy5nlvVdbrAS5Jz0=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
     attrs
+    bibtexparser_2
     colorlog
     lxml
     markdown
@@ -47,7 +48,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    mock
     postgresql
     pytest-cov-stub
     pytest-mock
