From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sasmodels: switch to pypa builder
Date: Fri, 27 Sep 2024 02:54:27 +0000
Message-ID: <344781.patch.7d1fd25075c2@nixpkgs.nixlore.dev>
In-Reply-To: <344781@nixpkgs.nixlore.dev>
References: <344781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344781/commits/7d1fd25075c2095daebed0d566d3ea2298b3759e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sasmodels/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index 2b27dd862da0..cfde1753b645 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  setuptools,
   pytest,
   numpy,
   scipy,
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "sasmodels";
   version = "1.0.8";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -26,9 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-fa6/13z11AuTRItZOEmTbjpU1aT6Ur7evi6UvVvXQck=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ opencl-headers ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     docutils
     matplotlib
     numpy
