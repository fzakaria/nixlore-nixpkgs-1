From: "Bit Borealis" <theotheroracle@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmbootstrap: 2.3.1 > 3.0.0
Date: Wed, 13 Nov 2024 03:26:13 +0000
Message-ID: <355579.patch.625c8e4ce8c2@nixpkgs.nixlore.dev>
In-Reply-To: <355579@nixpkgs.nixlore.dev>
References: <355579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355579/commits/625c8e4ce8c221a0e1267f60da9d01767d316da0
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmbootstrap/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index cee9a0b13b7e..1263a6988406 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , git
+, multipath-tools
 , openssl
 , ps
 , fetchFromGitLab
@@ -11,14 +12,15 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
-  version = "2.3.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitLab {
-    owner = "postmarketos";
+    owner = "postmarketOS";
     repo = pname;
     rev = version;
-    hash = "sha256-0hC84Gyfr1FOpZGAc7pAhz/QBSTA5A/Lu/ZJdzlEcX4=";
+    hash = "sha256-hUrWMU4V7tf/qVR4geR5FsCQ+BZA+zCPTdCZGN1PMKk=";
+    domain = "gitlab.postmarketos.org";
   };
 
   pmb_test = "${src}/test";
@@ -89,6 +91,7 @@ python3Packages.buildPythonApplication rec {
     "test_newapkbuild"
     "test_package"
     "test_package_from_aports"
+    "test_pkgrepo_pmaports"
     "test_pkgrel_bump"
     "test_pmbootstrap_status"
     "test_print_checks_git_repo"
@@ -110,7 +113,7 @@ python3Packages.buildPythonApplication rec {
     "test_version"
   ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ git openssl ]}" ];
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ git openssl multipath-tools ]}" ];
 
   passthru.updateScript = gitUpdater { };
 
