From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.internetarchive: refactor
Date: Wed, 20 Mar 2024 05:11:30 +0000
Message-ID: <297363.patch.eb376cf623f2@nixpkgs.nixlore.dev>
In-Reply-To: <297363@nixpkgs.nixlore.dev>
References: <297363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297363/commits/eb376cf623f21e305f07a321ef14b8ceeed3b237
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/internetarchive/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/internetarchive/default.nix b/pkgs/development/python-modules/internetarchive/default.nix
index 8228932c5011..ee5edadb1870 100644
--- a/pkgs/development/python-modules/internetarchive/default.nix
+++ b/pkgs/development/python-modules/internetarchive/default.nix
@@ -16,12 +16,10 @@
 buildPythonPackage rec {
   pname = "internetarchive";
   version = "3.7.0";
-
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  # no tests data included in PyPI tarball
   src = fetchFromGitHub {
     owner = "jjjake";
     repo = "internetarchive";
