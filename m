From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snscrape: add patch to fix find_module deprecation
Date: Fri, 06 Sep 2024 08:45:06 +0000
Message-ID: <340029.patch.fb6971a27001@nixpkgs.nixlore.dev>
In-Reply-To: <340029@nixpkgs.nixlore.dev>
References: <340029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340029/commits/fb6971a27001aae45487b4960da184d063d27cfa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snscrape/default.nix       | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/snscrape/default.nix b/pkgs/development/python-modules/snscrape/default.nix
index 2b9f149e20c8..b2b4622c3838 100644
--- a/pkgs/development/python-modules/snscrape/default.nix
+++ b/pkgs/development/python-modules/snscrape/default.nix
@@ -3,6 +3,7 @@
   beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   filelock,
   lxml,
   pythonOlder,
@@ -14,20 +15,29 @@
 buildPythonPackage rec {
   pname = "snscrape";
   version = "0.7.0.20230622";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "JustAnotherArchivist";
-    repo = pname;
+    repo = "snscrape";
     rev = "refs/tags/v${version}";
     hash = "sha256-9xAUMr1SWFePEvIz6DFEexk9Txex3u8wPNfMAdxEUCA=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  patches = [
+    # Fix find_module deprecation, https://github.com/JustAnotherArchivist/snscrape/pull/1036
+    (fetchpatch {
+      name = "fix-find-module.patch";
+      url = "https://github.com/JustAnotherArchivist/snscrape/commit/7f4717aaaaa8d4c96fa1dbe72ded799a722732ee.patch";
+      hash = "sha256-6O9bZ5GlTPuR0MML/O4DDRBcDX/CJbU54ZE551cfPHo=";
+    })
+  ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools-scm ];
+
+  dependencies = [
     beautifulsoup4
     filelock
     lxml
@@ -44,9 +54,9 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Social networking service scraper";
-    mainProgram = "snscrape";
     homepage = "https://github.com/JustAnotherArchivist/snscrape";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ ivan ];
+    mainProgram = "snscrape";
   };
 }
