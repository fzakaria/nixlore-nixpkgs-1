From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyls-isort: add missing setuptools build dependency
Date: Thu, 25 Jul 2024 12:35:52 +0000
Message-ID: <329890.patch.f767f1d1f274@nixpkgs.nixlore.dev>
In-Reply-To: <329890@nixpkgs.nixlore.dev>
References: <329890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329890/commits/f767f1d1f2744a1e211a28c84409fc9ab8abd78b
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyls-isort/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyls-isort/default.nix b/pkgs/development/python-modules/pyls-isort/default.nix
index 5dc8cd76b1a2..cc2048cc0450 100644
--- a/pkgs/development/python-modules/pyls-isort/default.nix
+++ b/pkgs/development/python-modules/pyls-isort/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   python-lsp-server,
   isort,
 }:
@@ -23,6 +24,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyls_isort" ];
 
+  build-system = [ setuptools ];
+
   dependencies = [
     isort
     python-lsp-server
