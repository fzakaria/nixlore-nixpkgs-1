From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbit: 2.1.0 -> 2.2.0
Date: Wed, 28 Aug 2024 21:13:49 +0000
Message-ID: <338030.patch.3bdb21ef9a7c@nixpkgs.nixlore.dev>
In-Reply-To: <338030@nixpkgs.nixlore.dev>
References: <338030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338030/commits/3bdb21ef9a7c1e816b06acfa5b1c0fc242ea7e8b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natarajan-chidambaram/RABBIT/compare/refs/tags/2.1.0...2.2.0
---
 pkgs/by-name/ra/rabbit/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rabbit/package.nix b/pkgs/by-name/ra/rabbit/package.nix
index 0ae3c134fe9f..7806d49558c8 100644
--- a/pkgs/by-name/ra/rabbit/package.nix
+++ b/pkgs/by-name/ra/rabbit/package.nix
@@ -5,19 +5,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "rabbit";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "natarajan-chidambaram";
     repo = "RABBIT";
     rev = "refs/tags/${version}";
-    hash = "sha256-l5k5wPEd6/x7xHc+GlnoyTry7GRTnzNiTLxrLAZFVzQ=";
+    hash = "sha256-diy94QhgLHLvkb1kKhGDxiHAyQ43BNJUXjHFYahEDpw=";
   };
 
   pythonRelaxDeps = [
     "numpy"
+    "scikit-learn"
     "scipy"
+    "tqdm"
   ];
 
   build-system = [
@@ -26,6 +28,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   dependencies = with python3.pkgs; [
+    joblib
     numpy
     pandas
     python-dateutil
@@ -34,7 +37,6 @@ python3.pkgs.buildPythonApplication rec {
     scipy
     tqdm
     urllib3
-    xgboost
   ];
 
   pythonImportsCheck = [ "rabbit" ];
