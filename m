From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ghc-settings-edit: avoid the use of filesets
Date: Sat, 05 Oct 2024 20:46:35 +0000
Message-ID: <346733.patch.98063255ff94@nixpkgs.nixlore.dev>
In-Reply-To: <346733@nixpkgs.nixlore.dev>
References: <346733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346733/commits/98063255ff948d4596685f8ba5adb80af2339e6c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be 0 rebuilds, except it fixes the installer tests, as
lib.filesets is somehow broken when combining chroot stores with
channel references (???).

Running nixosTests.installer.simple with this reverted will reproduce
the issue consistently.

CC @infinisil
---
 .../tools/haskell/ghc-settings-edit/default.nix       | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/haskell/ghc-settings-edit/default.nix b/pkgs/development/tools/haskell/ghc-settings-edit/default.nix
index fa5146a128bb..4cd19aebcdd7 100644
--- a/pkgs/development/tools/haskell/ghc-settings-edit/default.nix
+++ b/pkgs/development/tools/haskell/ghc-settings-edit/default.nix
@@ -8,13 +8,10 @@
 mkDerivation {
   pname = "ghc-settings-edit";
   version = "0.1.0";
-  src = lib.fileset.toSource {
-    root = ./.;
-    fileset = lib.fileset.unions [
-      ./Setup.hs
-      ./ghc-settings-edit.lhs
-      ./ghc-settings-edit.cabal
-    ];
+  src = builtins.path {
+    path = ./.;
+    name = "source";
+    filter = path: _: (builtins.baseNameOf path) != "default.nix";
   };
   isLibrary = false;
   isExecutable = true;
