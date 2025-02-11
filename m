From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.castepxbin: unpin numpy
Date: Tue, 11 Feb 2025 04:18:23 +0000
Message-ID: <381060.patch.4d4d821e1a0d@nixpkgs.nixlore.dev>
In-Reply-To: <381060@nixpkgs.nixlore.dev>
References: <381060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381060/commits/4d4d821e1a0d76af0ab632568b0c7e487d1259d4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/castepxbin/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/castepxbin/default.nix b/pkgs/development/python-modules/castepxbin/default.nix
index 18e753488d1b..72c6e4513478 100644
--- a/pkgs/development/python-modules/castepxbin/default.nix
+++ b/pkgs/development/python-modules/castepxbin/default.nix
@@ -12,11 +12,10 @@
 buildPythonPackage rec {
   pname = "castepxbin";
   version = "0.3.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "zhubonan";
     repo = "castepxbin";
@@ -24,9 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-6kumVnm4PLRxuKO6Uz0iHzfYuu21hFC7EPRsc3S1kxE=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
