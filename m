From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hg-git: fix build
Date: Thu, 14 Nov 2024 06:50:37 +0000
Message-ID: <355834.patch.ebbdc8722253@nixpkgs.nixlore.dev>
In-Reply-To: <355834@nixpkgs.nixlore.dev>
References: <355834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355834/commits/ebbdc87222538e37ae0934ed189f0603896d3ae3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hg-git/default.nix         | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hg-git/default.nix b/pkgs/development/python-modules/hg-git/default.nix
index 2a4c67d100b4..5c7e8c42a1cd 100644
--- a/pkgs/development/python-modules/hg-git/default.nix
+++ b/pkgs/development/python-modules/hg-git/default.nix
@@ -7,6 +7,7 @@
   dulwich,
   mercurial,
   pythonOlder,
+  unzip,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-lqnCi4MjdPVCIXdYAIDGdRY5zcU5QPrSHzy+NKysMtc=";
   };
 
+  pythonRelaxDeps = [
+    "dulwich"
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -34,10 +39,25 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hggit" ];
 
-  meta = with lib; {
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    patchShebangs .
+    pushd tests
+    ./run-tests.py
+    popd
+
+    runHook postCheck
+  '';
+
+  meta = {
     description = "Push and pull from a Git server using Mercurial";
     homepage = "https://hg-git.github.io/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ koral ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ koral ];
   };
 }
