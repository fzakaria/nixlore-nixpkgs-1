From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6: make separateDebugInfo a default true parameter on qtModule
Date: Sat, 19 Oct 2024 19:33:51 +0000
Message-ID: <349846.patch.9ed8991443e9@nixpkgs.nixlore.dev>
In-Reply-To: <349846@nixpkgs.nixlore.dev>
References: <349846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349846/commits/9ed8991443e976e139195785cd166bfd3c275df7
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/qtModule.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 38fe348f0c2c..8fd42daed0a3 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -7,6 +7,7 @@
 , moveBuildTree
 , srcs
 , patches ? [ ]
+, separateDebugInfo ? true
 }:
 
 args:
@@ -17,7 +18,7 @@ let
   src = args.src or srcs.${pname}.src;
 in
 stdenv.mkDerivation (args // {
-  inherit pname version src;
+  inherit pname version separateDebugInfo src;
   patches = args.patches or patches.${pname} or [ ];
 
   buildInputs =
@@ -32,7 +33,6 @@ stdenv.mkDerivation (args // {
   moveToDev = false;
 
   outputs = args.outputs or [ "out" "dev" ];
-  separateDebugInfo = true;
 
   dontWrapQtApps = args.dontWrapQtApps or true;
 }) // {
