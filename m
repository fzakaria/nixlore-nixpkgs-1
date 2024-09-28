From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixpkgs-review: modernize
Date: Sat, 28 Sep 2024 17:54:39 +0000
Message-ID: <345147.patch.2e913231ee30@nixpkgs.nixlore.dev>
In-Reply-To: <345147@nixpkgs.nixlore.dev>
References: <345147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345147/commits/2e913231ee30600d7acb5cc54ff0a435468d934f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nixpkgs-review/default.nix   | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index 34cd5cd2d41b..3923fbb4449d 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -18,7 +18,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "nixpkgs-review";
   version = "2.10.5";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
@@ -27,17 +27,22 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-dRTKE8gkV298ZmMokyy3Ufer/Lp1GQYdEhIBoLhloEQ=";
   };
 
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = lib.optionals withAutocomplete [
+    python3.pkgs.argcomplete
+  ];
+
   nativeBuildInputs =
     [
       installShellFiles
-      python3.pkgs.setuptools
     ]
     ++ lib.optionals withAutocomplete [
       python3.pkgs.argcomplete
     ];
 
-  propagatedBuildInputs = [ python3.pkgs.argcomplete ];
-
   makeWrapperArgs =
     let
       binPath = [
