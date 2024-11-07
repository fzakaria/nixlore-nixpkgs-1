From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytubefix: test failures
Date: Thu, 07 Nov 2024 02:53:46 +0000
Message-ID: <354126.patch.b23f5362c52e@nixpkgs.nixlore.dev>
In-Reply-To: <354126@nixpkgs.nixlore.dev>
References: <354126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354126/commits/b23f5362c52efcc41e7046154be8db8ac1bce107
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two kinds of test failures show in Hydra:

1. tests failing due to lack of DNS
1. tests genuinely failing

The latter one has an open PR, which will likely fix this for an upcoming version, with the patch included here.
The first one now has an open issue upstream and which may or may not be fixed.
Disabling those tests has been suggested in #351298 already, which ended up not being merged.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/development/python-modules/pytubefix/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pytubefix/default.nix b/pkgs/development/python-modules/pytubefix/default.nix
index 3610c50b3a00..6e9c0b80d450 100644
--- a/pkgs/development/python-modules/pytubefix/default.nix
+++ b/pkgs/development/python-modules/pytubefix/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   pytestCheckHook,
 }:
@@ -22,6 +23,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  patches = [
+    # cipher test: correct function name resolution (https://github.com/JuanBindez/pytubefix/pull/316)
+    (fetchpatch {
+      url = "https://github.com/JuanBindez/pytubefix/commit/25a90fd3552c85944e140e8ba65ef0ded935dcf0.patch";
+      hash = "sha256-RXVA6XTrnI3N6/wYm8hSQAg0zXPWMdSairnKuCNlZBs=";
+    })
+  ];
+
   disabledTestPaths = [
     # require network access
     "tests/test_captions.py"
@@ -31,6 +40,7 @@ buildPythonPackage rec {
     "tests/test_main.py"
     "tests/test_query.py"
     "tests/test_streams.py"
+    "tests/contrib/test_playlist.py"
   ];
 
   pythonImportsCheck = [ "pytubefix" ];
