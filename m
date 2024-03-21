From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nbstripout: 0.6.1 -> 0.7.1
Date: Thu, 21 Mar 2024 17:18:16 +0000
Message-ID: <297772.patch.f2623bf89f39@nixpkgs.nixlore.dev>
In-Reply-To: <297772@nixpkgs.nixlore.dev>
References: <297772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297772/commits/f2623bf89f393e24754cf308c1ccedb1d57aefd1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/nbstripout/default.nix | 40 ++++++++-----------
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/version-management/nbstripout/default.nix b/pkgs/applications/version-management/nbstripout/default.nix
index 854c66a6d5e4..90f8f854e3cd 100644
--- a/pkgs/applications/version-management/nbstripout/default.nix
+++ b/pkgs/applications/version-management/nbstripout/default.nix
@@ -1,44 +1,38 @@
 { lib
 , python3
-, fetchPypi
-, coreutils
+, fetchFromGitHub
 , git
-, mercurial
 }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.6.1";
+  version = "0.7.1";
   pname = "nbstripout";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-kGW83RSIs4bk88CB/8HUj0UTovjYv00NmiggjF2v6dM=";
+  src = fetchFromGitHub {
+    owner = "kynan";
+    repo = "nbstripout";
+    rev = "refs/tags/${version}";
+    hash = "sha256-LqUK8JDUV0Fbr24BSzPz1Idbdu0Z1FXyvv3J4z1yclE=";
   };
 
-  # for some reason, darwin uses /bin/sh echo native instead of echo binary, so
-  # force using the echo binary
-  postPatch = ''
-    substituteInPlace tests/test-git.t --replace "echo" "${coreutils}/bin/echo"
-  '';
+  build-system = [
+    python3.pkgs.setuptools
+  ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    ipython
-    nbformat
+  dependencies = [
+    python3.pkgs.nbformat
   ];
 
   nativeCheckInputs = [
-    coreutils
     git
-    mercurial
-  ] ++ (with python3.pkgs; [
-    pytest-cram
-    pytestCheckHook
-  ]);
+    python3.pkgs.pytestCheckHook
+  ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
     export PATH=$out/bin:$PATH
-    git config --global init.defaultBranch main
+    substituteInPlace pytest.ini \
+      --replace-fail "--ruff" ""
   '';
 
   meta = {
