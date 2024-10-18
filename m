From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tempest: add missing pynacl checkInput to fix build
Date: Fri, 18 Oct 2024 12:14:18 +0000
Message-ID: <349523.patch.284e618ce5b9@nixpkgs.nixlore.dev>
In-Reply-To: <349523@nixpkgs.nixlore.dev>
References: <349523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349523/commits/284e618ce5b9f917ed435daa9bbc4e9407870484
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #348971
---
 pkgs/development/python-modules/tempest/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index fcae826816fb..63ed58fca0b9 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -19,6 +19,7 @@
   paramiko,
   pbr,
   prettytable,
+  pynacl,
   python,
   pythonOlder,
   pyyaml,
@@ -74,6 +75,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     hacking
     oslotest
+    pynacl
     stestr
   ];
 
