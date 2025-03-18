From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.nbdime: skip failing test on darwin
Date: Tue, 18 Mar 2025 16:34:26 +0000
Message-ID: <391012.patch.f7a5049ad99d@nixpkgs.nixlore.dev>
In-Reply-To: <391012@nixpkgs.nixlore.dev>
References: <391012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391012/commits/f7a5049ad99de4a38cca1815cf4d2f357163f0d8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nbdime/default.nix         | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
index 581e7463ff78..61f420899a2d 100644
--- a/pkgs/development/python-modules/nbdime/default.nix
+++ b/pkgs/development/python-modules/nbdime/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
 
@@ -61,19 +62,24 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests = [
-    # subprocess.CalledProcessError: Command '['git', 'diff', 'base', 'diff.ipynb']' returned non-zero exit status 128.
-    # git-nbdiffdriver diff: line 1: git-nbdiffdriver: command not found
-    # fatal: external diff died, stopping at diff.ipynb
-    "test_git_diffdriver"
+  disabledTests =
+    [
+      # subprocess.CalledProcessError: Command '['git', 'diff', 'base', 'diff.ipynb']' returned non-zero exit status 128.
+      # git-nbdiffdriver diff: line 1: git-nbdiffdriver: command not found
+      # fatal: external diff died, stopping at diff.ipynb
+      "test_git_diffdriver"
 
-    # subprocess.CalledProcessError: Command '['git', 'merge', 'remote-no-conflict']' returned non-zero exit status 1.
-    "test_git_mergedriver"
+      # subprocess.CalledProcessError: Command '['git', 'merge', 'remote-no-conflict']' returned non-zero exit status 1.
+      "test_git_mergedriver"
 
-    # Require network access
-    "test_git_difftool"
-    "test_git_mergetool"
-  ];
+      # Require network access
+      "test_git_difftool"
+      "test_git_mergetool"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # OSError: Could not find system gitattributes location!
+      "test_locate_gitattributes_syste"
+    ];
 
   preCheck = ''
     git config --global user.email "janedoe@example.com"
