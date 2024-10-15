From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] setconf: use the new Python packaging guidelines
Date: Tue, 15 Oct 2024 00:04:36 +0000
Message-ID: <348648.patch.86c95053d3ca@nixpkgs.nixlore.dev>
In-Reply-To: <348648@nixpkgs.nixlore.dev>
References: <348648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348648/commits/86c95053d3ca882063aaca17be1c23765f86e17b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/setconf/default.nix | 11 +++++++----
 pkgs/top-level/all-packages.nix     |  2 +-
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/setconf/default.nix b/pkgs/tools/misc/setconf/default.nix
index fd43ad6350cf..320ae683c5cb 100644
--- a/pkgs/tools/misc/setconf/default.nix
+++ b/pkgs/tools/misc/setconf/default.nix
@@ -1,12 +1,11 @@
 { lib
-, buildPythonApplication
+, python3Packages
 , fetchFromGitHub
 }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "setconf";
   version = "0.7.7";
-  format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "xyproto";
@@ -15,11 +14,15 @@ buildPythonApplication rec {
     hash = "sha256-HYZdDtDlGrT3zssDdMW3559hhC+cPy8qkmM8d9zEa1A=";
   };
 
+  build-system = with python3Packages; [ setuptools ];
+
+  pyproject = true;
+
   meta = {
     homepage = "https://github.com/xyproto/setconf";
     description = "Small utility for changing settings in configuration textfiles";
     changelog = "https://github.com/xyproto/setconf/releases/tag/${version}";
-    maintainers = [ lib.maintainers.AndersonTorres ];
     mainProgram = "setconf";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d325c2dfeadb..86f1ee307fb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32325,7 +32325,7 @@ with pkgs;
 
   secretscanner = callPackage ../tools/security/secretscanner { };
 
-  setconf = python3.pkgs.callPackage ../tools/misc/setconf { };
+  setconf = callPackage ../tools/misc/setconf { };
 
   semiphemeral = callPackage ../tools/misc/semiphemeral { };
 
