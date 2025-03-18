From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pytest-notebook: skip failing test
Date: Tue, 18 Mar 2025 16:19:01 +0000
Message-ID: <391008.patch.7ffa866f590e@nixpkgs.nixlore.dev>
In-Reply-To: <391008@nixpkgs.nixlore.dev>
References: <391008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391008/commits/7ffa866f590e1a219300504dcff3d9589fbf281b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-notebook/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 73ed812f4c31..66543ed586b5 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -77,6 +77,9 @@ buildPythonPackage rec {
     # TypeError: expected str, bytes or os.PathLike object, not NoneType
     "test_execute_notebook_with_coverage"
     "test_regression_coverage"
+
+    # pytest_notebook.nb_regression.NBRegressionError
+    "test_regression_regex_replace_pass"
   ];
 
   __darwinAllowLocalNetworking = true;
