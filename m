From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] python312Packages.commitizen: use `writableTmpDirAsHomeHook`
Date: Tue, 13 May 2025 06:13:42 +0000
Message-ID: <406679.patch.fb9c747eb228@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/fb9c747eb22825b1f1a49d014ce67ef701d223d3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commitizen/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/commitizen/default.nix b/pkgs/development/python-modules/commitizen/default.nix
index 0ca92814d195..c03eaed2ea10 100644
--- a/pkgs/development/python-modules/commitizen/default.nix
+++ b/pkgs/development/python-modules/commitizen/default.nix
@@ -22,6 +22,7 @@
   tomlkit,
   gitMinimal,
   gitSetupHook,
+  writableTmpDirAsHomeHook,
   py,
   pytest-freezer,
   pytest-mock,
@@ -78,6 +79,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-regressions
     pytest7CheckHook
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "commitizen" ];
@@ -85,7 +87,6 @@ buildPythonPackage rec {
   # The tests require a functional git installation
   # which requires a valid HOME directory.
   preCheck = ''
-    export HOME="$(mktemp -d)"
     git init .
   '';
 
