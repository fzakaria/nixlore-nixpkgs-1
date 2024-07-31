From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cron-descriptor: pyproject = true, use pypa hooks
Date: Wed, 31 Jul 2024 09:41:23 +0000
Message-ID: <331241.patch.5593ad598a73@nixpkgs.nixlore.dev>
In-Reply-To: <331241@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241/commits/5593ad598a7381ccf1b5e5aa1562369bafdf118c
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cron-descriptor/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
index 77eb4e3d821e..8259c4bc238a 100644
--- a/pkgs/development/python-modules/cron-descriptor/default.nix
+++ b/pkgs/development/python-modules/cron-descriptor/default.nix
@@ -1,14 +1,16 @@
 {
   lib,
   python,
-  buildPythonPackage,
   fetchFromGitHub,
+  buildPythonPackage,
   mock,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "cron_descriptor";
   version = "1.4.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Salamek";
@@ -22,6 +24,7 @@ buildPythonPackage rec {
     sed -i "/'pep8\|flake8\|pep8-naming',/d" setup.py
   '';
 
+  build-system = [ setuptools ];
   checkInputs = [ mock ];
 
   checkPhase = ''
