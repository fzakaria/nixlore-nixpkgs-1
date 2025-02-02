From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nvchecker: 2.15.1 -> 2.16
Date: Sun, 02 Feb 2025 18:33:50 +0000
Message-ID: <378902.patch.e27c3afbc4d7@nixpkgs.nixlore.dev>
In-Reply-To: <378902@nixpkgs.nixlore.dev>
References: <378902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378902/commits/e27c3afbc4d783310fd4481b76412d92c475df79
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvchecker/default.nix            | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nvchecker/default.nix b/pkgs/development/python-modules/nvchecker/default.nix
index 57f0a7c68240..d93ae1ba406d 100644
--- a/pkgs/development/python-modules/nvchecker/default.nix
+++ b/pkgs/development/python-modules/nvchecker/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "nvchecker";
-  version = "2.15.1";
+  version = "2.16";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,12 +30,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "lilydjwg";
     repo = "nvchecker";
-    rev = "v${version}";
-    hash = "sha256-dK3rZCoSukCzPOFVectQiF6qplUuDBh9qyN8JL0+j20=";
+    tag = "v${version}";
+    hash = "sha256-HdL3BnjQZzKXtjhQqDst6dJH82g3BONFsGUnwzDMRDA=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
-    setuptools
     docutils
     installShellFiles
   ];
@@ -76,11 +77,11 @@ buildPythonPackage rec {
     htmlparser = [ lxml ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "New version checker for software";
     homepage = "https://github.com/lilydjwg/nvchecker";
     changelog = "https://github.com/lilydjwg/nvchecker/releases/tag/v${version}";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
