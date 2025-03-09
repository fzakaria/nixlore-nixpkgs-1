From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.rubymarshal: fix build
Date: Sun, 09 Mar 2025 03:59:03 +0000
Message-ID: <388362.patch.5178a55328ca@nixpkgs.nixlore.dev>
In-Reply-To: <388362@nixpkgs.nixlore.dev>
References: <388362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388362/commits/5178a55328cad2858de10b125d36ba55fbc9de28
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rubymarshal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rubymarshal/default.nix b/pkgs/development/python-modules/rubymarshal/default.nix
index 0e2ada2d063c..11b1ec990727 100644
--- a/pkgs/development/python-modules/rubymarshal/default.nix
+++ b/pkgs/development/python-modules/rubymarshal/default.nix
@@ -2,14 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  hypothesis,
+  poetry-core,
   isPy3k,
 }:
 
 buildPythonPackage rec {
   pname = "rubymarshal";
   version = "1.2.8";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     sha256 = "sha256-8+8KxCjsawlFXd1Bgq/8jY0TSB9l8UHaNMkcqfoz7hs=";
   };
 
-  propagatedBuildInputs = [ hypothesis ];
+  build-system = [ poetry-core ];
 
   # pypi doesn't distribute tests
   doCheck = false;
