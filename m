From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.openusd: drop the buildPython* argument "stdenv"
Date: Sun, 03 Dec 2023 23:25:09 +0000
Message-ID: <271947.patch.7dded068c7c6@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/7dded068c7c6c8d96fc0617045b13bd02a55fa71
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openusd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 50b9fb4c5ab4..0e8348a1f623 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -48,6 +48,8 @@ let
   pyside-tools-uic = writeShellScriptBin "pyside6-uic" ''
     exec ${qt6.qtbase}/libexec/uic -g python "$@"
   '';
+
+  stdenv = python.stdenv;
 in
 
 buildPythonPackage rec {
@@ -62,8 +64,6 @@ buildPythonPackage rec {
     hash = "sha256-slBJleeDi0mCVThty4NUX4M9vaCLV+E8rnp1Ab77TmE=";
   };
 
-  stdenv = python.stdenv;
-
   outputs = [ "out" ] ++ lib.optional withDocs "doc";
 
   patches = [
