From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revup: refactor
Date: Wed, 31 Jan 2024 18:03:57 +0000
Message-ID: <285328.patch.c0d49df60ce5@nixpkgs.nixlore.dev>
In-Reply-To: <285328@nixpkgs.nixlore.dev>
References: <285328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285328/commits/c0d49df60ce55c39d0a6d887045be6a7e1ecd7d2
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the application documentation/usage guide, this should be
packaged as buildPythonApplication.
---
 pkgs/by-name/re/revup/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/revup/package.nix b/pkgs/by-name/re/revup/package.nix
index 2aacb3ce5670..e89679407727 100644
--- a/pkgs/by-name/re/revup/package.nix
+++ b/pkgs/by-name/re/revup/package.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , python3
 , fetchPypi
 }:
@@ -12,7 +11,7 @@ let
     hash = "sha256-EaBI414m5kihuaOkaHYAzvVxeJCgMIh9lD0JnCeVdZM=";
   };
 in
-python3.pkgs.buildPythonPackage {
+python3.pkgs.buildPythonApplication {
   inherit pname version src;
 
   nativeBuildInputs = with python3.pkgs; [
@@ -39,7 +38,7 @@ python3.pkgs.buildPythonPackage {
 
   meta = {
     homepage = "https://github.com/Skydio/revup";
-    description = " Revolutionary github tools";
+    description = "Efficient git workflow and code review toolkit";
     longDescription = ''
       Revup provides command-line tools that allow developers to iterate faster
       on parallel changes and reduce the overhead of creating and maintaining
