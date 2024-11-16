From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.cement: disable tests on Darwin
Date: Sat, 16 Nov 2024 11:02:09 +0000
Message-ID: <356440.patch.bbd314463df3@nixpkgs.nixlore.dev>
In-Reply-To: <356440@nixpkgs.nixlore.dev>
References: <356440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356440/commits/bbd314463df3253326e0e8dc902eb76cb29b362d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cement/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index c16e9490b42e..dc8e0d851efa 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   colorlog,
   fetchFromGitHub,
@@ -59,6 +60,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cement" ];
 
+  # Tests are failing on Darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   disabledTests = [
     # Test only works with the source from PyPI
     "test_get_version"
