From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.asn1tools: add pytest-xdist
Date: Tue, 16 Jan 2024 11:37:44 +0000
Message-ID: <281313.patch.ed829b9ed8e3@nixpkgs.nixlore.dev>
In-Reply-To: <281313@nixpkgs.nixlore.dev>
References: <281313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281313/commits/ed829b9ed8e32e69c274dee79518525960e5f6d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This speeds up the tests from 33.5 sec to 8.5 sec.
---
 pkgs/development/python-modules/asn1tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
index 923736c0af28..5083b20f3b33 100644
--- a/pkgs/development/python-modules/asn1tools/default.nix
+++ b/pkgs/development/python-modules/asn1tools/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , prompt-toolkit
 , pyparsing
+, pytest-xdist
 , pytestCheckHook
 , pythonOlder
 , setuptools
@@ -43,6 +44,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues passthru.optional-depdendencies);
 
