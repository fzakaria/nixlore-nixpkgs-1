From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] python312Packages.qudida: use opencv-python
Date: Sun, 03 Nov 2024 00:15:24 +0000
Message-ID: <353249.patch.ceb628a5667c@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/ceb628a5667cfa7846db69a948af169ffc29eb97
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qudida/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
index 7e0bac314b25..6900eef961c7 100644
--- a/pkgs/development/python-modules/qudida/default.nix
+++ b/pkgs/development/python-modules/qudida/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   numpy,
-  opencv4,
+  opencv-python,
   pythonOlder,
   scikit-learn,
   typing-extensions,
@@ -21,12 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-2xmOKIerDJqgAj5WWvv/Qd+3azYfhf1eE/eA11uhjMg=";
   };
 
-
-  pythonRemoveDeps = [ "opencv-python" ];
-
   propagatedBuildInputs = [
     numpy
-    opencv4
+    opencv-python
     scikit-learn
     typing-extensions
   ];
