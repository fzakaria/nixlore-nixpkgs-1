From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixpkgs-manual: move shell to package
Date: Mon, 13 May 2024 20:23:15 +0000
Message-ID: <311459.patch.eaa78111043c@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459/commits/eaa78111043c898f26e870668593299526ae5db1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix | 5 +++++
 doc/shell.nix               | 8 +-------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index c0213bad4c27..ec9f524df436 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -99,6 +99,11 @@ stdenvNoCC.mkDerivation (
 
       pythonInterpreterTable = callPackage ./python-interpreter-table.nix { };
 
+      shell = callPackage ../../pkgs/tools/nix/web-devmode.nix {
+        buildArgs = "./.";
+        open = "/${common.outputPath}/${common.indexPath}";
+      };
+
       tests.manpage-urls = callPackage ../tests/manpage-urls.nix { };
     };
   }
diff --git a/doc/shell.nix b/doc/shell.nix
index d0d05d7ee4c4..3aad697742b2 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -3,11 +3,5 @@ let
     config = { };
     overlays = [ ];
   };
-
-  common = import ./common.nix;
-  inherit (common) outputPath indexPath;
 in
-pkgs.callPackage ../pkgs/tools/nix/web-devmode.nix {
-  buildArgs = "./.";
-  open = "/${outputPath}/${indexPath}";
-}
+pkgs.nixpkgs-manual.shell
