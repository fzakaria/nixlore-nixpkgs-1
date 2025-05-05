From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysmartdl: fix tests
Date: Mon, 05 May 2025 22:42:07 +0000
Message-ID: <404507.patch.565a8722a179@nixpkgs.nixlore.dev>
In-Reply-To: <404507@nixpkgs.nixlore.dev>
References: <404507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404507/commits/565a8722a179d393c419b8d7a997719e12643a1a
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python 3.13 drops `unittest.makeSuite` but provides an easy to use
alternative under `unittest.TestLoader`.
this alternative is old enough to work in all python 3 versions that
nixpkgs contains (currently 9..13), might aswell use it for all of them

even if it really doesn't matter functionally, `pythonAtLeast` would
introduce unnecessary differences between the packages built for
different python versions
---
 pkgs/development/python-modules/pysmartdl/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysmartdl/default.nix b/pkgs/development/python-modules/pysmartdl/default.nix
index b4ce005ff063..d14850086ed9 100644
--- a/pkgs/development/python-modules/pysmartdl/default.nix
+++ b/pkgs/development/python-modules/pysmartdl/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # https://docs.python.org/3/whatsnew/3.13.html#unittest
+  preCheck = ''
+    substituteInPlace test/test_pySmartDL.py \
+      --replace-fail 'unittest.makeSuite(' 'unittest.TestLoader().loadTestsFromTestCase('
+  '';
   disabledTests = [
     # touch the network
     "test_basic_auth"
