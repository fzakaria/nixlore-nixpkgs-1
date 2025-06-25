From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.uv: add `versionCheckHook` to use inherited `versionCheckProgramArg`
Date: Wed, 25 Jun 2025 19:28:10 +0000
Message-ID: <420015.patch.ccc16772ba13@nixpkgs.nixlore.dev>
In-Reply-To: <420015@nixpkgs.nixlore.dev>
References: <420015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420015/commits/ccc16772ba13bc761d639acb116c1c4f91116c10
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c185b63cd5368aa3660eb32e71e6264c2299b6d4)
---
 pkgs/development/python-modules/uv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/uv/default.nix b/pkgs/development/python-modules/uv/default.nix
index 6d0bbdb3cd24..726a861372db 100644
--- a/pkgs/development/python-modules/uv/default.nix
+++ b/pkgs/development/python-modules/uv/default.nix
@@ -3,6 +3,7 @@
   installShellFiles,
   rustPlatform,
   pkgs,
+  versionCheckHook,
 }:
 
 buildPythonPackage {
@@ -28,6 +29,8 @@ buildPythonPackage {
     rustPlatform.maturinBuildHook
   ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   pyproject = true;
   pythonImportsCheck = [ "uv" ];
 }
