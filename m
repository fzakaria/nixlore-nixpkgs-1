From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.strpdatetime: fix build
Date: Fri, 07 Mar 2025 19:30:42 +0000
Message-ID: <387997.patch.c798d0e6dad8@nixpkgs.nixlore.dev>
In-Reply-To: <387997@nixpkgs.nixlore.dev>
References: <387997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387997/commits/c798d0e6dad8392db2f51f7f07c605176553d8a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/strpdatetime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strpdatetime/default.nix b/pkgs/development/python-modules/strpdatetime/default.nix
index a660acda9b8f..4980f4e1cb61 100644
--- a/pkgs/development/python-modules/strpdatetime/default.nix
+++ b/pkgs/development/python-modules/strpdatetime/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   textx,
   pytestCheckHook,
 }:
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     hash = "sha256-a+KUM9gQAcNg3ju+YyQXafDlADYCV6B+Wy7EBtcO3S4=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [ textx ];
   pythonRelaxDeps = [ "textx" ];
