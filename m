From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.xrootd: improve xrootd overriding
Date: Thu, 15 Feb 2024 15:10:21 +0000
Message-ID: <289072.patch.725afced4b0f@nixpkgs.nixlore.dev>
In-Reply-To: <289072@nixpkgs.nixlore.dev>
References: <289072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289072/commits/725afced4b0f2d493637dc7aa375b06e8718a7f7
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it easier to override its pkgs.xrootd dependency.
- Pass pkgs.xrootd as `xrootd` instead of `pkgs`.
- Call with `inherit (pkgs) xrootd;`
---
 pkgs/development/python-modules/xrootd/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                 | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xrootd/default.nix b/pkgs/development/python-modules/xrootd/default.nix
index 626a5e46e4c4..d17a56e2f914 100644
--- a/pkgs/development/python-modules/xrootd/default.nix
+++ b/pkgs/development/python-modules/xrootd/default.nix
@@ -3,14 +3,14 @@
 , cmake
 , setuptools
 , wheel
-, pkgs
+, xrootd
 }:
 
 buildPythonPackage rec {
   pname = "xrootd";
   pyproject = true;
 
-  inherit (pkgs.xrootd) version src;
+  inherit (xrootd) version src;
 
   sourceRoot = "${src.name}/bindings/python";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    pkgs.xrootd
+    xrootd
   ];
 
   dontUseCmakeConfigure = true;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92354bbb789b..5ab985d51f0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16419,7 +16419,9 @@ self: super: with self; {
 
   xpybutil = callPackage ../development/python-modules/xpybutil { };
 
-  xrootd = callPackage ../development/python-modules/xrootd { };
+  xrootd = callPackage ../development/python-modules/xrootd {
+    inherit (pkgs) xrootd;
+  };
 
   xsdata = callPackage ../development/python-modules/xsdata { };
 
