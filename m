From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] Avoid top-level `with ...;` in pkgs/development/tools/vcstool/default.nix
Date: Mon, 25 Mar 2024 21:35:01 +0000
Message-ID: <299022.patch.35e500ef64ba@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/35e500ef64ba395897d32ebf3a97325dec200bc5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vcstool/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
index 0350c7296fde..78b7413afbd3 100644
--- a/pkgs/development/tools/vcstool/default.nix
+++ b/pkgs/development/tools/vcstool/default.nix
@@ -1,7 +1,10 @@
 { lib, python3Packages, fetchPypi
 , git, breezy, subversion }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers makeBinPath;
+  inherit (python3Packages) buildPythonApplication pyyaml setuptools;
+in
 
 buildPythonApplication rec {
   pname = "vcstool";
@@ -14,11 +17,11 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [ pyyaml setuptools ];
 
-  makeWrapperArgs = ["--prefix" "PATH" ":" (lib.makeBinPath [ git breezy subversion ])];
+  makeWrapperArgs = ["--prefix" "PATH" ":" (makeBinPath [ git breezy subversion ])];
 
   doCheck = false; # requires network
 
-  meta = with lib; {
+  meta = {
     description = "Provides a command line tool to invoke vcs commands on multiple repositories";
     homepage = "https://github.com/dirk-thomas/vcstool";
     license = licenses.asl20;
