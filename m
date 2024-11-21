From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.ghc: fix windres settings reference when cross-compiling for windows
Date: Thu, 21 Nov 2024 02:19:24 +0000
Message-ID: <357744.patch.7e90fcc68c53@nixpkgs.nixlore.dev>
In-Reply-To: <357744@nixpkgs.nixlore.dev>
References: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744/commits/7e90fcc68c538ded3409d93d21292ee6e4646d49
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error: `could not execute: /bin/false`
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 63ef692cee6b..20c5af9494aa 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -403,6 +403,8 @@ let
           ld = cc.bintools;
           "ld.gold" = cc.bintools;
 
+          windres = cc.bintools;
+
           otool = cc.bintools.bintools;
 
           # GHC needs install_name_tool on all darwin platforms. The same one can
@@ -821,6 +823,10 @@ stdenv.mkDerivation (
               "${llvmPackages.clang}/bin/${llvmPackages.clang.targetPrefix}clang"
           }"
       ''
+      + lib.optionalString stdenv.targetPlatform.isWindows ''
+        ghc-settings-edit "$settingsFile" \
+        "windres command" "${toolPath "windres" installCC}"
+      ''
       + ''
 
         # Install the bash completion file.
