From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.rmsd: switch to pypa builder
Date: Mon, 13 Jan 2025 21:05:12 +0000
Message-ID: <373555.patch.270356aa6021@nixpkgs.nixlore.dev>
In-Reply-To: <373555@nixpkgs.nixlore.dev>
References: <373555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373555/commits/270356aa6021c84e83ed332113bfab393af630cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmsd/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rmsd/default.nix b/pkgs/development/python-modules/rmsd/default.nix
index 80d3b1e8b546..825016480b35 100644
--- a/pkgs/development/python-modules/rmsd/default.nix
+++ b/pkgs/development/python-modules/rmsd/default.nix
@@ -2,21 +2,28 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  numpy,
   scipy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "rmsd";
   version = "1.6.4";
-  format = "setuptools";
-
-  propagatedBuildInputs = [ scipy ];
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dhLsFGts45PitSVZxXw5FND3EOeHHWYrH8PZJEYoq+M=";
   };
 
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
   pythonImportsCheck = [ "rmsd" ];
 
   meta = with lib; {
