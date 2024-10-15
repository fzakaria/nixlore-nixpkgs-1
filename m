From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3{11,12}Packages.nose2pytest: disable tests
Date: Tue, 15 Oct 2024 06:50:30 +0000
Message-ID: <348699.patch.364ddc4e940b@nixpkgs.nixlore.dev>
In-Reply-To: <348699@nixpkgs.nixlore.dev>
References: <348699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348699/commits/364ddc4e940b38652ba3a3b0d579dae1e513cd71
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nose2pytest/default.nix           | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/nose2pytest/default.nix b/pkgs/development/python-modules/nose2pytest/default.nix
index b7a765f696f3..72f554e8a501 100644
--- a/pkgs/development/python-modules/nose2pytest/default.nix
+++ b/pkgs/development/python-modules/nose2pytest/default.nix
@@ -6,8 +6,6 @@
   setuptools,
   fissix,
   pytest,
-  pytestCheckHook,
-  nose,
 }:
 
 let
@@ -43,14 +41,8 @@ buildPythonPackage {
     pytest
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    nose
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  # Tests depend on nose!
+  doCheck = false;
 
   pythonImportsCheck = [ "nose2pytest.assert_tools" ];
 
