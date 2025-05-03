From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-book: disable tests that fail to close sqlite
Date: Sat, 03 May 2025 19:15:21 +0000
Message-ID: <403989.patch.995fef5c2108@nixpkgs.nixlore.dev>
In-Reply-To: <403989@nixpkgs.nixlore.dev>
References: <403989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403989/commits/995fef5c210851915b7ef93718718ac9b7680562
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyter-book/default.nix   | 55 +++++++++----------
 1 file changed, 27 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 018aa8e3c3b8..385379e9f89f 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -92,34 +92,33 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests =
-    [
-      # touch the network
-      "test_create_from_cookiecutter"
-
-      # flaky?
-      "test_execution_timeout"
-
-      # require texlive
-      "test_toc"
-      "test_toc_latex_parts"
-      "test_toc_latex_urllink"
-
-      # AssertionError: assert 'There was an error in building your book' in '1'
-      "test_build_errors"
-
-      # WARNING: Executing notebook failed: CellExecutionError [mystnb.exec]
-      "test_build_dirhtml_from_template"
-      "test_build_from_template"
-      "test_build_page"
-      "test_build_singlehtml_from_template"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x115dcc9a0>
-      # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x115dcc9a0>
-      "test_clean_html_latex"
-      "test_clean_latex"
-    ];
+  disabledTests = [
+    # touch the network
+    "test_create_from_cookiecutter"
+
+    # flaky?
+    "test_execution_timeout"
+
+    # require texlive
+    "test_toc"
+    "test_toc_latex_parts"
+    "test_toc_latex_urllink"
+
+    # AssertionError: assert 'There was an error in building your book' in '1'
+    "test_build_errors"
+
+    # WARNING: Executing notebook failed: CellExecutionError [mystnb.exec]
+    "test_build_dirhtml_from_template"
+    "test_build_from_template"
+    "test_build_page"
+    "test_build_singlehtml_from_template"
+
+    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x115dcc9a0>
+    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x115dcc9a0>
+    "test_clean_book"
+    "test_clean_html_latex"
+    "test_clean_latex"
+  ];
 
   disabledTestPaths = [
     # require texlive
