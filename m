From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.pybind11: detect boost & eigen automatically
Date: Mon, 23 Jun 2025 10:45:06 +0000
Message-ID: <419220.patch.82870bf53942@nixpkgs.nixlore.dev>
In-Reply-To: <419220@nixpkgs.nixlore.dev>
References: <419220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419220/commits/82870bf53942eb6144f56b2240c1d8bdcd1a2c35
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index fc79b7730721..ea80df1ac938 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
       # Used only for building tests - something we do even when cross
       # compiling.
       catch2
+      boost
+      eigen
     ]
     ++ lib.optionals (pythonOlder "3.9") [
       libxcrypt
@@ -59,8 +61,6 @@ buildPythonPackage rec {
   dontUseCmakeBuildDir = true;
 
   cmakeFlags = [
-    "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
-    "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
     # Always build tests, because even when cross compiling building the tests
     # is another confirmation that everything is OK.
     "-DBUILD_TESTING=ON"
