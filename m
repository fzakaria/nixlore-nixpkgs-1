From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.mapnik: drop the buildPython* argument stdenv
Date: Sun, 03 Dec 2023 23:25:11 +0000
Message-ID: <271947.patch.0779bb14ba47@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/0779bb14ba4739f3179a14cd2ead7ac79fa75d73
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-mapnik/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-mapnik/default.nix b/pkgs/development/python-modules/python-mapnik/default.nix
index 33770c3d8291..34f06a3177b7 100644
--- a/pkgs/development/python-modules/python-mapnik/default.nix
+++ b/pkgs/development/python-modules/python-mapnik/default.nix
@@ -27,6 +27,9 @@
   sparsehash,
 }:
 
+let
+  stdenv = python.stdenv;
+in
 buildPythonPackage rec {
   pname = "python-mapnik";
   version = "3.0.16-unstable-2024-02-22";
@@ -53,8 +56,6 @@ buildPythonPackage rec {
     ./python-mapnik_std_optional.patch
   ];
 
-  stdenv = python.stdenv;
-
   build-system = [ setuptools ];
 
   nativeBuildInputs = [
