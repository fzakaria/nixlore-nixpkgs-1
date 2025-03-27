From: "Jack Maloney" <jmmaloney4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nbstripout: fix tests
Date: Thu, 27 Mar 2025 00:02:32 +0000
Message-ID: <393553.patch.fd455da9cf15@nixpkgs.nixlore.dev>
In-Reply-To: <393553@nixpkgs.nixlore.dev>
References: <393553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393553/commits/fd455da9cf150debce222abca5ef7f834b1d37e3
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0090bf428c629c4b516fab58fef41ec4dce11e06)
---
 .../version-management/nbstripout/default.nix | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index ce37a420700c..d5368969a6b6 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchPypi,
+  fetchFromGitHub,
   coreutils,
   git,
   mercurial,
@@ -16,11 +17,12 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-6qyLa05yno3+Hl3ywPi6RKvFoXplRI8EgBQfgL4jC7E=";
   };
 
-  # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
-  # force using the echo binary
-  postPatch = ''
-    substituteInPlace tests/test-git.t --replace "echo" "${coreutils}/bin/echo"
-  '';
+  testAssets = fetchFromGitHub {
+    owner = "kynan";
+    repo = "nbstripout";
+    rev = "${version}";
+    hash = "sha256-OSJLrWkYQIhcdyofS3Bo39ppsU6K3A4546UKB8Q1GGg=";
+  };
 
   propagatedBuildInputs = with python3.pkgs; [
     ipython
@@ -34,14 +36,21 @@ python3.pkgs.buildPythonApplication rec {
       mercurial
     ]
     ++ (with python3.pkgs; [
-      pytest-cram
       pytestCheckHook
     ]);
 
+  checkInputs = [
+    testAssets
+  ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
     export PATH=$out/bin:$PATH
     git config --global init.defaultBranch main
+
+    cp -r --no-preserve=mode,ownership ${testAssets}/tests/e2e_notebooks $TMPDIR/e2e_notebooks
+    chmod -R +w $TMPDIR/e2e_notebooks
+    substituteInPlace tests/test_end_to_end.py --replace "tests/e2e_notebooks" "$TMPDIR/e2e_notebooks"
   '';
 
   meta = {
