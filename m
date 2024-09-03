From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.trafilatura: 1.12.0 -> 1.12.1
Date: Tue, 03 Sep 2024 19:32:02 +0000
Message-ID: <339323.patch.7e7cd1164b79@nixpkgs.nixlore.dev>
In-Reply-To: <339323@nixpkgs.nixlore.dev>
References: <339323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339323/commits/7e7cd1164b79bd4276a40734c964d73424c356ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adbar/trafilatura/blob/v1.12.1/HISTORY.md
---
 pkgs/development/python-modules/trafilatura/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index 984d95c00cb1..06d380df90fd 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "trafilatura";
-  version = "1.12.0";
+  version = "1.12.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-F9IHTs/ixWK/CGPefoOfrRTMZtX5gJB0HqqRjqv7+dU=";
+    hash = "sha256-iYkdtkbdhNmPs0ovrte6hMIuVJAAe1h9BZkDbTUWR2A=";
   };
 
   # Patch out gui cli because it is not supported in this packaging and
@@ -55,13 +55,14 @@ buildPythonPackage rec {
     "test_cli_pipeline"
     "test_crawl_page"
     "test_download"
+    "test_feeds_helpers"
     "test_fetch"
+    "test_is_live_page"
     "test_meta_redirections"
     "test_probing"
     "test_queue"
     "test_redirection"
     "test_whole"
-    "test_is_live_page"
   ];
 
   pythonImportsCheck = [ "trafilatura" ];
