From: "Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.jax: drop redundant parens
Date: Fri, 28 Jun 2024 13:31:05 +0000
Message-ID: <323154.patch.039cf11847c9@nixpkgs.nixlore.dev>
In-Reply-To: <323154@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154/commits/039cf11847c90338c1e58f5afcbc689a885be214
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/jax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 4a1b17a42f9c..ec8c53daab46 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -131,10 +131,10 @@ buildPythonPackage rec {
     # Segmentation fault. See https://gist.github.com/zimbatm/e9b61891f3bcf5e4aaefd13f94344fba
     "tests/linalg_test.py"
   ]
-  ++ (lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+  ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
     # RuntimeWarning: invalid value encountered in cast
     "tests/lax_test.py"
-  ]);
+  ];
 
   pythonImportsCheck = [ "jax" ];
 
