From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 76/84] python313Packages.ghome-foyer-api: relax protobuf constraint
Date: Tue, 06 May 2025 14:23:36 +0000
Message-ID: <404653.patch.867d3118e65f@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653/commits/867d3118e65f58bd03106013b99c05f5c666da61
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and disable the unused checkPhase.
---
 pkgs/development/python-modules/ghome-foyer-api/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ghome-foyer-api/default.nix b/pkgs/development/python-modules/ghome-foyer-api/default.nix
index d171953e2983..4025dd890f2a 100644
--- a/pkgs/development/python-modules/ghome-foyer-api/default.nix
+++ b/pkgs/development/python-modules/ghome-foyer-api/default.nix
@@ -25,11 +25,15 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     grpcio
     protobuf
   ];
 
+  doCheck = false; # no tests
+
+  pythonRelaxDeps = [ "protobuf" ];
+
   meta = {
     description = "Generated Python protobuf stubs for Google Home internal API";
     homepage = "https://github.com/KapJI/ghome-foyer-api";
