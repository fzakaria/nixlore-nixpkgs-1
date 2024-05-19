From: "Craft" <djcraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pmbootstrap: 2.2.0 -> 2.3.1
Date: Sun, 19 May 2024 19:23:29 +0000
Message-ID: <312969.patch.e889a40276b9@nixpkgs.nixlore.dev>
In-Reply-To: <312969@nixpkgs.nixlore.dev>
References: <312969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312969/commits/e889a40276b9063055a378b7865efd70a1194d73
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating buildPythonApplication to python3Packages and adding nativeBuildInputs for setuptools
---
 pkgs/tools/misc/pmbootstrap/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
index f92e10cbb065..4077092e36a0 100644
--- a/pkgs/tools/misc/pmbootstrap/default.nix
+++ b/pkgs/tools/misc/pmbootstrap/default.nix
@@ -1,9 +1,12 @@
-{ stdenv, lib, git, openssl, buildPythonApplication, pytestCheckHook, ps
+{ stdenv, lib, git, openssl, python3Packages, pytestCheckHook, ps
 , fetchPypi, fetchFromGitLab, sudo }:
 
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pmbootstrap";
   version = "2.3.1";
+  pythonproject = true;
+
+  nativeBuildInputs = with python3Packages; [ setuptools ];
 
   src = fetchFromGitLab {
     owner = "postmarketos";
