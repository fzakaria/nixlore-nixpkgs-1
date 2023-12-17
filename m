From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.constantly: 15.1.0 -> 23.10.4
Date: Sun, 17 Dec 2023 23:16:18 +0000
Message-ID: <275087.patch.5f1690353b62@nixpkgs.nixlore.dev>
In-Reply-To: <275087@nixpkgs.nixlore.dev>
References: <275087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275087/commits/5f1690353b625202d3c889f26a020d8911e3646c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/constantly/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/constantly/default.nix b/pkgs/development/python-modules/constantly/default.nix
index 4aad363632c2..a02494a0e3a9 100644
--- a/pkgs/development/python-modules/constantly/default.nix
+++ b/pkgs/development/python-modules/constantly/default.nix
@@ -1,21 +1,23 @@
-{ lib, buildPythonPackage, fetchFromGitHub, twisted }:
+{ lib, buildPythonPackage, fetchFromGitHub, twisted, versioneer }:
 
 let
   self = buildPythonPackage rec {
     pname = "constantly";
-    version = "15.1.0";
+    version = "23.10.4";
     format = "setuptools";
 
     src = fetchFromGitHub {
       owner = "twisted";
       repo = "constantly";
       rev = version;
-      hash = "sha256-0RPK5Vy0b6V4ubvm+vfNOAua7Qpa6j+G+QNExFuHgUU=";
+      hash = "sha256-HTj6zbrCrxvh0PeSkeCSOCloTrVGUX6+o57snrKf6PA=";
     };
 
     # would create dependency loop with twisted
     doCheck = false;
 
+    propagatedBuildInputs = [ versioneer ];
+
     nativeCheckInputs = [ twisted ];
 
     checkPhase = ''
