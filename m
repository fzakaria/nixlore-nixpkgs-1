From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyfume: relax fst-pso
Date: Mon, 02 Jun 2025 19:49:22 +0000
Message-ID: <413347.patch.54a9c1f2532d@nixpkgs.nixlore.dev>
In-Reply-To: <413347@nixpkgs.nixlore.dev>
References: <413347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413347/commits/54a9c1f2532d46767f1827b0f77bdc0953f720b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfume/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyfume/default.nix b/pkgs/development/python-modules/pyfume/default.nix
index b79bf238d48c..e6649fb17153 100644
--- a/pkgs/development/python-modules/pyfume/default.nix
+++ b/pkgs/development/python-modules/pyfume/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools ];
 
   pythonRelaxDeps = [
+    "fst-pso"
     "numpy"
     "pandas"
     "scipy"
@@ -50,7 +51,7 @@ buildPythonPackage rec {
     description = "Python package for fuzzy model estimation";
     homepage = "https://github.com/CaroFuchs/pyFUME";
     changelog = "https://github.com/CaroFuchs/pyFUME/releases/tag/${version}";
-    license = with licenses; [ gpl3Only ];
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ fab ];
   };
 }
