From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python313Packages.wtforms-sqlalchemy: fix build system
Date: Thu, 13 Mar 2025 18:13:49 +0000
Message-ID: <389579.patch.fb6db3dff8e7@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/fb6db3dff8e7ddda3ea52b65f1bdc413b137404d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/wtforms-sqlalchemy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
index b4bb6534a58d..d60a9aa186e2 100644
--- a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   pytestCheckHook,
-  setuptools,
   sqlalchemy,
   wtforms,
 }:
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   };
 
   build-system = [
-    setuptools
+    hatchling
   ];
 
   dependencies = [
