From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flare-floss: 3.1.0 -> 3.1.1
Date: Fri, 01 Nov 2024 07:32:51 +0000
Message-ID: <352806.patch.81a20c20bf32@nixpkgs.nixlore.dev>
In-Reply-To: <352806@nixpkgs.nixlore.dev>
References: <352806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352806/commits/81a20c20bf32fc740475b260395ffdcb054bfbe7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mandiant/flare-floss/compare/refs/tags/v3.1.0...v3.1.1

Changelog: https://github.com/mandiant/flare-floss/releases/tag/v3.1.1
---
 pkgs/tools/security/flare-floss/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/flare-floss/default.nix b/pkgs/tools/security/flare-floss/default.nix
index 08ca48bc097a..020793273066 100644
--- a/pkgs/tools/security/flare-floss/default.nix
+++ b/pkgs/tools/security/flare-floss/default.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "flare-floss";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -14,17 +14,16 @@ python3.pkgs.buildPythonPackage rec {
     repo = "flare-floss";
     rev = "refs/tags/v${version}";
     fetchSubmodules = true; # for tests
-    hash = "sha256-a20q7kavWwCsfnAW02+IY0jKERMxkJ+2nid/CwQxC9E=";
+    hash = "sha256-ciyF1Pt5KdUsmpTgvfgE81hhTHBM5zMBcZpom99R5GY=";
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "==" ">="
-
     substituteInPlace floss/main.py \
       --replace 'sigs_path = os.path.join(get_default_root(), "sigs")' 'sigs_path = "'"$out"'/share/flare-floss/sigs"'
   '';
 
+  pythonRelaxDeps = [ "networkx" ];
+
   build-system = with python3.pkgs; [
     setuptools
     setuptools-scm
@@ -34,6 +33,7 @@ python3.pkgs.buildPythonPackage rec {
     with python3.pkgs;
     [
       binary2strings
+      dncil
       halo
       networkx
       pefile
