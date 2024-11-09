From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.arxiv: init at 2.1.0
Date: Sat, 09 Nov 2024 18:18:37 +0000
Message-ID: <354823.patch.89281cba811d@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823/commits/89281cba811ddd2f18cabe1b11bb21d8c19b82b5
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arxiv/default.nix          | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/arxiv/default.nix

diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
new file mode 100644
index 000000000000..87628f6d2cb6
--- /dev/null
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  feedparser,
+  requests,
+
+  # tests
+  mock,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "arxiv";
+  version = "2.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lukasschwab";
+    repo = "arxiv.py";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Niu3N0QTVxucboQx1FQq1757Hjj1VVWeDZn7O7YtjWY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    feedparser
+    requests
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+  ];
+
+  disabledTests = [
+    # Require network access
+    "test_from_feed_entry"
+    "test_download_from_query"
+    "test_download_tarfile_from_query"
+    "test_download_with_custom_slugify_from_query"
+    "test_get_short_id"
+    "test_invalid_format_id"
+    "test_invalid_id"
+    "test_legacy_ids"
+    "test_max_results"
+    "test_missing_title"
+    "test_no_duplicates"
+    "test_nonexistent_id_in_list"
+    "test_offset"
+    "test_query_page_count"
+    "test_result_shape"
+    "test_search_results_offset"
+  ];
+
+  pythonImportsCheck = [ "arxiv" ];
+
+  meta = {
+    description = "Python wrapper for the arXiv API";
+    homepage = "https://github.com/lukasschwab/arxiv.py";
+    changelog = "https://github.com/lukasschwab/arxiv.py/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.octvs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3781cbfb0b26..4b60e32fc0e1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -810,6 +810,8 @@ self: super: with self; {
 
   arviz = callPackage ../development/python-modules/arviz { };
 
+  arxiv = callPackage ../development/python-modules/arxiv { };
+
   arxiv2bib = callPackage ../development/python-modules/arxiv2bib { };
 
   asana = callPackage ../development/python-modules/asana { };
