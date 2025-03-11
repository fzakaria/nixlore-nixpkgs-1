From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] use version agnostic buildPythonApplication
Date: Tue, 11 Mar 2025 14:29:30 +0000
Message-ID: <388988.patch.ec744fd47274@nixpkgs.nixlore.dev>
In-Reply-To: <388988@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988/commits/ec744fd47274a3650f17f7bec104954e74aa7851
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/gi/git-dumper/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index f959ab6262e0..4b6148ea20ae 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  python3,
   fetchFromGitHub,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "git-dumper";
   version = "1.0.8";
   pyproject = true;
@@ -17,10 +17,10 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   build-system = [
-    python3.pkgs.setuptools
+    python3Packages.setuptools
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     beautifulsoup4
     dulwich
     pysocks
