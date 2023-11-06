From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.rank_bm25: rename to rank-bm25
Date: Mon, 06 Nov 2023 12:34:37 +0000
Message-ID: <265845.patch.93ed8114908d@nixpkgs.nixlore.dev>
In-Reply-To: <265845@nixpkgs.nixlore.dev>
References: <265845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265845/commits/93ed8114908d950faa0ffe52818243e1eaa16b4b
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rank-bm25/default.nix      | 43 +++++++++++++++++++
 .../python-modules/rank_bm25/default.nix      | 43 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/python-modules/rank-bm25/default.nix
 delete mode 100644 pkgs/development/python-modules/rank_bm25/default.nix

diff --git a/pkgs/development/python-modules/rank-bm25/default.nix b/pkgs/development/python-modules/rank-bm25/default.nix
new file mode 100644
index 000000000000..9b0c5080449d
--- /dev/null
+++ b/pkgs/development/python-modules/rank-bm25/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, numpy
+}:
+let
+  pname = "rank-bm25";
+  version = "0.2.2";
+in
+buildPythonPackage {
+  inherit version pname;
+  format = "setuptools";
+
+  # Pypi source package doesn't contain tests
+  src = fetchFromGitHub {
+    owner = "dorianbrown";
+    repo = pname;
+    rev = version;
+    hash = "sha256-+BxQBflMm2AvCLAFFj52Jpkqn+KErwYXU1wztintgOg=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  postPatch = ''
+    # Upstream doesn't provide a PKG-INFO file
+    substituteInPlace setup.py --replace "get_version()" "'${version}'"
+  '';
+
+  propagatedBuildInputs = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "rank_bm25" ];
+
+  meta = with lib; {
+    description = "A Collection of BM25 Algorithms in Python";
+    homepage = "https://github.com/dorianbrown/rank_bm25";
+    changelog = "https://github.com/dorianbrown/rank_bm25/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/development/python-modules/rank_bm25/default.nix b/pkgs/development/python-modules/rank_bm25/default.nix
deleted file mode 100644
index 4019864f27d6..000000000000
--- a/pkgs/development/python-modules/rank_bm25/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildPythonPackage
-, pythonOlder
-, fetchFromGitHub
-, numpy
-}:
-let
-  pname = "rank_bm25";
-  version = "0.2.2";
-in
-buildPythonPackage {
-  inherit version pname;
-  format = "setuptools";
-
-  # Pypi source package doesn't contain tests
-  src = fetchFromGitHub {
-    owner = "dorianbrown";
-    repo = pname;
-    rev = version;
-    hash = "sha256-+BxQBflMm2AvCLAFFj52Jpkqn+KErwYXU1wztintgOg=";
-  };
-
-  disabled = pythonOlder "3.7";
-
-  postPatch = ''
-    # Upstream doesn't provide a PKG-INFO file
-    substituteInPlace setup.py --replace "get_version()" "'${version}'"
-  '';
-
-  propagatedBuildInputs = [
-    numpy
-  ];
-
-  pythonImportsCheck = [ "rank_bm25" ];
-
-  meta = with lib; {
-    description = "A Collection of BM25 Algorithms in Python";
-    homepage = "https://github.com/dorianbrown/rank_bm25";
-    changelog = "https://github.com/dorianbrown/rank_bm25/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4ecbcba3c28..7f85a048fcb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12015,7 +12015,7 @@ self: super: with self; {
 
   rangehttpserver = callPackage ../development/python-modules/rangehttpserver { };
 
-  rank_bm25 = callPackage ../development/python-modules/rank_bm25 { };
+  rank-bm25 = callPackage ../development/python-modules/rank-bm25 { };
 
   rapidfuzz = callPackage ../development/python-modules/rapidfuzz { };
 
