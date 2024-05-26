From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5.qtsvg: Fix cross
Date: Sun, 26 May 2024 01:19:03 +0000
Message-ID: <314724.patch.49522b6f397c@nixpkgs.nixlore.dev>
In-Reply-To: <314724@nixpkgs.nixlore.dev>
References: <314724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314724/commits/49522b6f397ce1a456e3a396a9682e3a4ad5e2f5
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt cross is really a mess.

```
$ nix build ".#pkgsCross.aarch64-multiplatform.qt5.qtsvg"
qtsvg-aarch64-unknown-linux-gnu> Error: detected mismatched Qt dependencies:
qtsvg-aarch64-unknown-linux-gnu>     /nix/store/.-qtbase-aarch64-unknown-linux-gnu-5.15.11-dev
qtsvg-aarch64-unknown-linux-gnu>     /nix/store/.-qtbase-5.15.11-dev
```

```
/nix/store/xm6g4inrfph2nh0m5g9p1ppqrkn1ca7k-qtsvg-aarch64-unknown-linux-gnu-5.15.12.drv
└───/nix/store/r6yh8h14hqbcx23zdvmsyj15gvhbvdwz-qmake-hook.drv
    └───/nix/store/0bkp01mapjqirs5f61255vwgpi306rm6-qtbase-5.15.12.drv
```
---
 pkgs/development/libraries/qt-5/qtModule.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 54d24e46092f..41c3b30f99fc 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -25,8 +25,14 @@ mkDerivation (args // {
 
   nativeBuildInputs =
     (args.nativeBuildInputs or []) ++ [
-      perl qmake
+      perl
+      # `qmake`(`pkgsBuildHost.qt5.qmake`) propagates `qtbase` which causes there to be
+      # `pkgsBuildHost.qt5.qtbase` and the `pkgsHostTarget.qt5.qtbase.dev` in the build environment
+      (if (stdenv.buildPlatform != stdenv.hostPlatform) then pkgsHostTarget.qt5.qmake else qmake)
     ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # .dev is required for binaries
+      # qmake propagates `qtbase` but on cross it's in `depsTargetTargetPropagated` so it's treated as a `buildInput`
+      # when qmake is in nativeBuildInputs
       pkgsHostTarget.qt5.qtbase.dev
     ];
   propagatedBuildInputs =
