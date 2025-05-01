From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python31{2,3,4}Packages.sjcl: fix build
Date: Thu, 01 May 2025 20:11:42 +0000
Message-ID: <403425.patch.0f84cc8b19f6@nixpkgs.nixlore.dev>
In-Reply-To: <403425@nixpkgs.nixlore.dev>
References: <403425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403425/commits/0f84cc8b19f630dc717a8cfa0603611ae53c0169
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sjcl was never running any unit tests in nixpkgs anyways[1], and python
3.12 seems to have introduced an error when no unit test is being run.

[1]: https://hydra.nixos.org/build/176216230/log/tail
---
 pkgs/development/python-modules/sjcl/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/sjcl/default.nix b/pkgs/development/python-modules/sjcl/default.nix
index ba519e78e952..780f0bed6cfd 100644
--- a/pkgs/development/python-modules/sjcl/default.nix
+++ b/pkgs/development/python-modules/sjcl/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   pycryptodome,
-  unittestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -23,8 +22,6 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ pycryptodome ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
   pythonImportsCheck = [ "sjcl" ];
 
   meta = with lib; {
