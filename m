From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "python312Packages.smart-open: add pynacl to checkInputs"
Date: Sat, 19 Oct 2024 14:34:23 +0000
Message-ID: <349795.patch.8a254de229d2@nixpkgs.nixlore.dev>
In-Reply-To: <349795@nixpkgs.nixlore.dev>
References: <349795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349795/commits/8a254de229d2d1ecfed4c36d33788774a820d4bd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a26a95a9a75c630a77796d4178c960ab8bd90dd8.
---
 pkgs/development/python-modules/smart-open/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/smart-open/default.nix b/pkgs/development/python-modules/smart-open/default.nix
index 5bce34054cc9..14ab3f7d467b 100644
--- a/pkgs/development/python-modules/smart-open/default.nix
+++ b/pkgs/development/python-modules/smart-open/default.nix
@@ -11,7 +11,6 @@
   requests,
   moto,
   paramiko,
-  pynacl,
   pytestCheckHook,
   responses,
   setuptools,
@@ -57,7 +56,6 @@ buildPythonPackage rec {
     moto
     pytestCheckHook
     responses
-    pynacl
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
   pytestFlagsArray = [ "smart_open" ];
