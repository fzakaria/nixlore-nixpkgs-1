From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gmpy2: 2.2.0a2 -> 2.2.1
Date: Tue, 19 Nov 2024 22:19:06 +0000
Message-ID: <357415.patch.fcc78f1c764d@nixpkgs.nixlore.dev>
In-Reply-To: <357415@nixpkgs.nixlore.dev>
References: <357415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357415/commits/fcc78f1c764d6a4d27ebca9bca800acf4027be1f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmpy2/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gmpy2/default.nix b/pkgs/development/python-modules/gmpy2/default.nix
index a2755f507e5e..8bf54bc24bc3 100644
--- a/pkgs/development/python-modules/gmpy2/default.nix
+++ b/pkgs/development/python-modules/gmpy2/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   isPyPy,
-  pythonOlder,
   setuptools,
   gmp,
   mpfr,
@@ -19,16 +18,16 @@
 
 buildPythonPackage rec {
   pname = "gmpy2";
-  version = "2.2.0a2";
+  version = "2.2.1";
   pyproject = true;
 
-  disabled = isPyPy || pythonOlder "3.7";
+  disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "aleaxit";
     repo = "gmpy";
-    tag = "gmpy2-${version}";
-    hash = "sha256-luLEDEY1cezhzZo4fXmM/MUg2YyAaz7n0HwSpbNayP8=";
+    tag = "v${version}";
+    hash = "sha256-wrMN3kqLnjItoybKYeo4Pp2M0uma7Kg0JEQM8lr6OI0=";
   };
 
   build-system = [ setuptools ];
