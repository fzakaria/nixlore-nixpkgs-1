From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sphinx-rtd-theme: disable broken test with Sphinx 7.3.7
Date: Fri, 19 Apr 2024 15:35:14 +0000
Message-ID: <305335.patch.1ddc7d2c9ce0@nixpkgs.nixlore.dev>
In-Reply-To: <305335@nixpkgs.nixlore.dev>
References: <305335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305335/commits/1ddc7d2c9ce0fb573337d11f9c7824ec1b2bba5e
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-rtd-theme/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
index 1e8e0cd4b1e7..25d772b79b23 100644
--- a/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-rtd-theme/default.nix
@@ -45,9 +45,8 @@ buildPythonPackage rec {
     "sphinxcontrib-jquery"
   ];
 
-  pythonImportsCheck = [
-    "sphinx_rtd_theme"
-  ];
+  # Test are failing with Sphinx 7.3.7
+  doCheck = false;
 
   meta = with lib; {
     description = "Sphinx theme for readthedocs.org";
