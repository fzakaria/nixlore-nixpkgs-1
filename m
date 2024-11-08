From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python312Packages.plotly: fix compatibility with numpy>=2
Date: Fri, 08 Nov 2024 22:48:48 +0000
Message-ID: <354627.patch.4a4e321ffdc1@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/4a4e321ffdc1378540f883b6c4ce632621e22a61
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plotly/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
index ab177fa01b32..9823c41c4fec 100644
--- a/pkgs/development/python-modules/plotly/default.nix
+++ b/pkgs/development/python-modules/plotly/default.nix
@@ -38,9 +38,18 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/packages/python/plotly";
 
+  # tracking numpy 2 issue: https://github.com/plotly/plotly.py/pull/4622
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "\"jupyterlab~=3.0;python_version>='3.6'\"," ""
+
+    substituteInPlace plotly/tests/test_optional/test_utils/test_utils.py \
+      --replace-fail "np.NaN" "np.nan" \
+      --replace-fail "np.NAN" "np.nan" \
+      --replace-fail "np.Inf" "np.inf"
+
+    substituteInPlace plotly/tests/test_optional/test_px/test_imshow.py \
+      --replace-fail "- 255 * img.max()" "- np.int64(255) * img.max()"
   '';
 
   env.SKIP_NPM = true;
@@ -91,6 +100,9 @@ buildPythonPackage rec {
     # AssertionError: assert "plotly" not in sys.modules
     "test_dependencies_not_imported"
     "test_lazy_imports"
+    # numpy2 related error, RecursionError
+    # https://github.com/plotly/plotly.py/pull/4622#issuecomment-2452886352
+    "test_masked_constants_example"
   ];
   disabledTestPaths =
     [
