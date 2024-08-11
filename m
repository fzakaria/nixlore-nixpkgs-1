From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.commitizen: refactor
Date: Sun, 11 Aug 2024 18:59:20 +0000
Message-ID: <333970.patch.29d3f0789363@nixpkgs.nixlore.dev>
In-Reply-To: <333970@nixpkgs.nixlore.dev>
References: <333970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333970/commits/29d3f0789363282cd5600cc029c3cdbd468aa2eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/commitizen/default.nix           | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 636d6c7334b6..17e10e8c0f42 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -32,13 +32,13 @@
 buildPythonPackage rec {
   pname = "commitizen";
   version = "3.29.0";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "commitizen-tools";
-    repo = pname;
+    repo = "commitizen";
     rev = "refs/tags/v${version}";
     hash = "sha256-7EQFip8r2Ey7Rbbwns1gvhsBOj7Hjm94NYhq8aANDIo=";
   };
@@ -48,12 +48,11 @@ buildPythonPackage rec {
     "decli"
   ];
 
-  nativeBuildInputs = [
-    poetry-core
-    installShellFiles
-  ];
+  build-system = [ poetry-core ];
+
+  nativeBuildInputs = [ installShellFiles ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     argcomplete
     charset-normalizer
     colorama
