From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.collections-extended: fix for python>=3.11
Date: Wed, 05 Mar 2025 09:18:18 +0000
Message-ID: <387244.patch.581106f28a96@nixpkgs.nixlore.dev>
In-Reply-To: <387244@nixpkgs.nixlore.dev>
References: <387244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387244/commits/581106f28a964ef274371145589bb00cc029cd2f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../collections-extended/default.nix          | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/collections-extended/default.nix b/pkgs/development/python-modules/collections-extended/default.nix
index 72648a5268d4..8ec5841773c5 100644
--- a/pkgs/development/python-modules/collections-extended/default.nix
+++ b/pkgs/development/python-modules/collections-extended/default.nix
@@ -5,26 +5,29 @@
   hypothesis,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "collections-extended";
   version = "2.0.2";
-  format = "pyproject";
-
-  # https://github.com/mlenzen/collections-extended/issues/198
-  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlenzen";
-    repo = pname;
-    rev = "v${version}";
+    repo = "collections-extended";
+    tag = "v${version}";
     hash = "sha256-cK13+CQUELKSiLpG747+C+RB5b6luu0mWLLXTT+uGH4=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  # shuffle's random option has been removed in python 3.11
+  postPatch = ''
+    substituteInPlace collections_extended/setlists.py \
+      --replace-fail \
+        "random_.shuffle(self._list, random=random)" \
+        "random_.shuffle(self._list)"
+  '';
+
+  build-system = [ poetry-core ];
 
   nativeCheckInputs = [
     hypothesis
@@ -33,10 +36,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "collections_extended" ];
 
-  meta = with lib; {
+  meta = {
     description = "Extra Python Collections - bags (multisets), setlists (unique list/indexed set), RangeMap and IndexedDict";
     homepage = "https://github.com/mlenzen/collections-extended";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ exarkun ];
+    changelog = "https://github.com/mlenzen/collections-extended/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ exarkun ];
   };
 }
