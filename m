From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pgsanity: fix build
Date: Fri, 14 Mar 2025 18:59:55 +0000
Message-ID: <389896.patch.96f4a027ad97@nixpkgs.nixlore.dev>
In-Reply-To: <389896@nixpkgs.nixlore.dev>
References: <389896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389896/commits/96f4a027ad9791bbde14e3405568c4d103584808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs postgresql instead of libpq, because it depends on the ecpg
binary.
---
 pkgs/development/python-modules/pgsanity/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 19c22876b93d..c9bb47e33d1e 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
-  libpq,
+  postgresql,
   unittestCheckHook,
 }:
 
@@ -22,7 +22,10 @@ buildPythonPackage rec {
 
   unittestFlagsArray = [ "test" ];
 
-  propagatedBuildInputs = [ libpq ];
+  propagatedBuildInputs = [ postgresql ];
+
+  # To find "ecpg"
+  nativeBuildInputs = [ (lib.getDev postgresql) ];
 
   meta = with lib; {
     homepage = "https://github.com/markdrago/pgsanity";
