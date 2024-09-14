From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libtool: Maybe fix darwin eval
Date: Sat, 14 Sep 2024 17:09:06 +0000
Message-ID: <341882.patch.577bcc760c2a@nixpkgs.nixlore.dev>
In-Reply-To: <341882@nixpkgs.nixlore.dev>
References: <341882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341882/commits/577bcc760c2ad26361725aaac1d2acd9a6a89aad
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/GrahamcOfBorg/7fdf483b59f60f4d0689d8094749dc5f

```
       … while evaluating derivation 'libtool-i686-w64-mingw32-2.4.7'
         whose name attribute is located at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'stdenv' of derivation 'libtool-i686-w64-mingw32-2.4.7'

         at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/make-derivation.nix:365:14:

          364|       args = attrs.args or ["-e" (attrs.builder or ./default-builder.sh)];
          365|       inherit stdenv;
             |              ^
          366|

       … while evaluating derivation 'stdenv-darwin'
         whose name attribute is located at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/default.nix:93:14

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-darwin'

         at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-3/pkgs/stdenv/generic/default.nix:121:14:

          120|
          121|       inherit initialPath shell
             |              ^
          122|         defaultNativeBuildInputs defaultBuildInputs;

       error: infinite recursion encountered
```
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 4526fa0db1b8..82ad06002d6b 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -18,7 +18,11 @@
 
 # `or` is because when cross-compiling `pkgsHostTarget.targetPackages.stdenv` will only have `cc`
 
-(pkgsHostTarget.targetPackages.stdenv.mkDerivation or pkgsHostTarget.stdenv.mkDerivation) rec {
+let
+  mkDerivation = if stdenv.hostPlatform.isDarwin then stdenv.mkDerivation else pkgsHostTarget.targetPackages.stdenv.mkDerivation or pkgsHostTarget.stdenv.mkDerivation;
+in
+
+mkDerivation rec {
   pname = "libtool";
   version = "2.4.7";
 
