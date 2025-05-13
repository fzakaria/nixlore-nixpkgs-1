From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/34] python312Packages.uv-dynamic-versioning: use `gitSetupHook`
Date: Tue, 13 May 2025 06:13:29 +0000
Message-ID: <406679.patch.ae7553cf8b02@nixpkgs.nixlore.dev>
In-Reply-To: <406679@nixpkgs.nixlore.dev>
References: <406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406679/commits/ae7553cf8b0281d0737925fc285b62e0816cd34d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uv-dynamic-versioning/default.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index 32bb64e8b834..a33f26c5ec83 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -18,6 +18,8 @@
   gitpython,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
+  gitSetupHook,
+  gitMinimal,
 }:
 
 buildPythonPackage rec {
@@ -52,15 +54,12 @@ buildPythonPackage rec {
     "uv_dynamic_versioning"
   ];
 
-  preCheck = ''
-    git config --global user.email "nobody@example.com"
-    git config --global user.name "Nobody"
-  '';
-
   nativeCheckInputs = [
     gitpython
     pytestCheckHook
     writableTmpDirAsHomeHook
+    gitSetupHook
+    gitMinimal
   ];
 
   meta = {
