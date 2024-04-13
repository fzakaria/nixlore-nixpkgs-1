From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.jwcrypto: add patch for CVE-2024-28102
Date: Sat, 13 Apr 2024 20:11:36 +0000
Message-ID: <303896.patch.c47e59337b38@nixpkgs.nixlore.dev>
In-Reply-To: <303896@nixpkgs.nixlore.dev>
References: <303896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303896/commits/c47e59337b382123a5419aff3c85d15418b12c67
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jwcrypto/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/jwcrypto/default.nix b/pkgs/development/python-modules/jwcrypto/default.nix
index 7bd3126b093e..4122f77e1bb6 100644
--- a/pkgs/development/python-modules/jwcrypto/default.nix
+++ b/pkgs/development/python-modules/jwcrypto/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, fetchpatch
 , cryptography
 , deprecated
 , pythonOlder
@@ -18,6 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-SLub9DN3cTYlNXnlK3X/4PmkpyHRM9AfRaC5HtX08a4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-28102.patch";
+      url = "https://github.com/latchset/jwcrypto/commit/90477a3b6e73da69740e00b8161f53fea19b831f.patch";
+      hash = "sha256-0+zjHEXEcL1ZqRaxFi3lo9nAg+Ny/ERpNCclF+0SrYI=";
+    })
+  ];
+
   propagatedBuildInputs = [
     cryptography
     deprecated
