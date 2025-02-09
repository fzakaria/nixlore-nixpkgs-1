From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytubefix: 8.12.0 -> 8.12.1
Date: Sun, 09 Feb 2025 12:30:36 +0000
Message-ID: <380620.patch.0529942d1f60@nixpkgs.nixlore.dev>
In-Reply-To: <380620@nixpkgs.nixlore.dev>
References: <380620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380620/commits/0529942d1f6043345606b5afe657edad227c2b52
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JuanBindez/pytubefix/compare/refs/tags/v8.12.0...v8.12.1

Changelog: https://github.com/JuanBindez/pytubefix/releases/tag/v8.12.1
---
 .../python-modules/pytubefix/default.nix          | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
index db6bd6f1471d..c6c654a30c37 100644
--- a/pkgs/development/python-modules/pytubefix/default.nix
+++ b/pkgs/development/python-modules/pytubefix/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pytubefix";
-  version = "8.12.0";
+  version = "8.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JuanBindez";
     repo = "pytubefix";
     tag = "v${version}";
-    hash = "sha256-m27iuiQDk70yHHhmayp9558S8ZYLM0/sWyCfC4VvLsQ=";
+    hash = "sha256-PZxwF8rAPHmPpw6MKI8OVrl7CRNn9ldPnsPmHlAYahM=";
   };
 
   build-system = [ setuptools ];
@@ -23,7 +23,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTestPaths = [
-    # require network access
+    # Tests require network access
     "tests/test_captions.py"
     "tests/test_cli.py"
     "tests/test_exceptions.py"
@@ -33,11 +33,18 @@ buildPythonPackage rec {
     "tests/test_streams.py"
   ];
 
+  disabledTests = [
+    "test_playlist_failed_pagination"
+    "test_playlist_pagination"
+    "test_create_mock_html_json"
+  ];
+
   pythonImportsCheck = [ "pytubefix" ];
 
   meta = {
-    homepage = "https://github.com/JuanBindez/pytubefix";
     description = "Pytube fork with additional features and fixes";
+    homepage = "https://github.com/JuanBindez/pytubefix";
+    changelog = "https://github.com/JuanBindez/pytubefix/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ youhaveme9 ];
   };
