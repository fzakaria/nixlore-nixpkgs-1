From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.reptor: refactor
Date: Tue, 09 Apr 2024 05:07:24 +0000
Message-ID: <302752.patch.6807b11d9dc7@nixpkgs.nixlore.dev>
In-Reply-To: <302752@nixpkgs.nixlore.dev>
References: <302752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302752/commits/6807b11d9dc7c03d9cc20e0c8269939622737d5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reptor/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/reptor/default.nix b/pkgs/development/python-modules/reptor/default.nix
index fd375f8836f1..f7c7b1975d51 100644
--- a/pkgs/development/python-modules/reptor/default.nix
+++ b/pkgs/development/python-modules/reptor/default.nix
@@ -47,10 +47,13 @@ buildPythonPackage rec {
   pythonRelaxDeps = true;
 
   build-system = [
-    pythonRelaxDepsHook
     setuptools
   ];
 
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
   dependencies = [
     asgiref
     certifi
