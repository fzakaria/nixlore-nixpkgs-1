From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "python312Packages.tempest: add missing pynacl checkInput to fix build"
Date: Sat, 19 Oct 2024 14:34:22 +0000
Message-ID: <349795.patch.db8416a302be@nixpkgs.nixlore.dev>
In-Reply-To: <349795@nixpkgs.nixlore.dev>
References: <349795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349795/commits/db8416a302be009f88602c1223bcc581367b2ca8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 284e618ce5b9f917ed435daa9bbc4e9407870484.
---
 pkgs/development/python-modules/tempest/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 1e9762bbaf0c..980165a6c29f 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -19,7 +19,6 @@
   paramiko,
   pbr,
   prettytable,
-  pynacl,
   python,
   pythonOlder,
   pyyaml,
@@ -75,7 +74,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     hacking
     oslotest
-    pynacl
     stestr
   ];
 
