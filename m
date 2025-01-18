From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] z3_4_13: init at 4.13.4
Date: Sat, 18 Jan 2025 19:44:57 +0000
Message-ID: <374875.patch.b5a5263d6ea1@nixpkgs.nixlore.dev>
In-Reply-To: <374875@nixpkgs.nixlore.dev>
References: <374875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374875/commits/b5a5263d6ea10a6a37128b2f7446b2fb4026a883
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc7bc1d7ccde12e4e89b82eac63137f33100c59c)
---
 pkgs/applications/science/logic/z3/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix                |  4 ++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
index 87c51feac19f..b8248a5370bf 100644
--- a/pkgs/applications/science/logic/z3/default.nix
+++ b/pkgs/applications/science/logic/z3/default.nix
@@ -16,7 +16,7 @@
 assert javaBindings -> jdk != null;
 assert ocamlBindings -> ocaml != null && findlib != null && zarith != null;
 
-let common = { version, sha256, patches ? [ ], tag ? "z3" }:
+let common = { version, sha256, patches ? [ ], tag ? "z3", doCheck ? true }:
   stdenv.mkDerivation rec {
     pname = "z3";
     inherit version sha256 patches;
@@ -58,9 +58,9 @@ let common = { version, sha256, patches ? [ ], tag ? "z3" }:
           ++ lib.optional pythonBindings "--python --pypkgdir=$out/${python.sitePackages}"
       ) + "\n" + "cd build";
 
-    doCheck = true;
+    inherit doCheck;
     checkPhase = ''
-      make test
+      make -j $NIX_BUILD_CORES test
       ./test-z3 -a
     '';
 
@@ -94,6 +94,10 @@ let common = { version, sha256, patches ? [ ], tag ? "z3" }:
   };
 in
 {
+  z3_4_13 = common {
+    version = "4.13.4";
+    sha256 = "sha256-8hWXCr6IuNVKkOegEmWooo5jkdmln9nU7wI8T882BSE=";
+  };
   z3_4_12 = common {
     version = "4.12.6";
     sha256 = "sha256-X4wfPWVSswENV0zXJp/5u9SQwGJWocLKJ/CNv57Bt+E=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7473ab7233e3..2c25a7d463c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17936,10 +17936,10 @@ with pkgs;
 
 
   inherit (callPackages ../applications/science/logic/z3 { python = python3; })
+    z3_4_13
     z3_4_12
     z3_4_11
-    z3_4_8;
-  inherit (callPackages ../applications/science/logic/z3 { python = python311; })
+    z3_4_8
     z3_4_8_5;
   z3 = z3_4_8;
   z3-tptp = callPackage ../applications/science/logic/z3/tptp.nix { };
