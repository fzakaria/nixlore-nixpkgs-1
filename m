From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqtgraph: fix tests with Qt 6.12.1
Date: Sat, 12 Dec 2026 18:34:06 +0000
Message-ID: <601459.patch.1d0db410e4fa@nixpkgs.nixlore.dev>
In-Reply-To: <601459@nixpkgs.nixlore.dev>
References: <601459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601459/commits/1d0db410e4fa42997c68df9aa1ecbd75cf538667
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping qt 6.12.0 -> 6.12.1 broke test_arrayToQPath.
Fix the test, as upstream did in
https://github.com/pyqtgraph/pyqtgraph/pull/3642/changes#diff-f98909e4b12774660110f3dd91988cef3428192aae2b73ac556680370a64ba9bL413

Resolves #599862

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/pyqtgraph/default.nix           |  7 +++++++
 .../pyqtgraph/qt-6.12.1-fold-moveto.patch          | 14 ++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyqtgraph/qt-6.12.1-fold-moveto.patch

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index 6ee92d850f6e..5a2d435a0b74 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -38,6 +38,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-T5rhaBtcKP/sYjCmYNMYR0BGttkiLhWTfEbZNeAdJJ0=";
   };
 
+  patches = [
+    # Qt 6.12.1 folds consecutive MoveTo elements when reading a QPainterPath
+    # from a QDataStream; adjust the test expectation accordingly.
+    # Remove once a release includes https://github.com/pyqtgraph/pyqtgraph/pull/3642
+    ./qt-6.12.1-fold-moveto.patch
+  ];
+
   build-system = [
     setuptools
   ];
diff --git a/pkgs/development/python-modules/pyqtgraph/qt-6.12.1-fold-moveto.patch b/pkgs/development/python-modules/pyqtgraph/qt-6.12.1-fold-moveto.patch
new file mode 100644
index 000000000000..b4ab07de60fd
--- /dev/null
+++ b/pkgs/development/python-modules/pyqtgraph/qt-6.12.1-fold-moveto.patch
@@ -0,0 +1,14 @@
+Qt 6.12.1 (qt/qtbase@1d3fb34c6966) folds consecutive MoveTo elements when
+deserializing a QPainterPath from a QDataStream, so the leading MoveTo is
+no longer present. Test-only subset of pyqtgraph/pyqtgraph#3642.
+
+--- a/tests/test_functions.py
++++ b/tests/test_functions.py
+@@ -389,7 +389,6 @@
+             (
+                 np.arange(5, dtype=dtype), np.arange(0, -5, step=-1).astype(dtype), np.array([0, 1, 0, 1, 0]),
+                 _handle_underflow(dtype,
+-                                  (MoveToElement, 0.0, 0.0),
+                                   (MoveToElement, 1.0, -1.0),
+                                   (LineToElement, 2.0, -2.0),
+                                   (MoveToElement, 3.0, -3.0),
