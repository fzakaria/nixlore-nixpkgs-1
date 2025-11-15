From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.qt5.qtsvg
Date: Sat, 15 Nov 2025 02:00:09 +0000
Message-ID: <269756.c3535386403@nixpkgs.nixlore.dev>
In-Reply-To: <269756@nixpkgs.nixlore.dev>
References: <269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269756#issuecomment-3535386403
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch fixes the cross compilation, but I don't know if this is the best way.


```diff
diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 4573e7c8ba40..38cb479ffe75 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -344,16 +344,9 @@ let
       env = callPackage ../qt-env.nix { };
 
       qmake = callPackage (
-        { qtbase }:
+        { }:
         makeSetupHook {
           name = "qmake-hook";
-          ${
-            if stdenv.buildPlatform == stdenv.hostPlatform then
-              "propagatedBuildInputs"
-            else
-              "depsTargetTargetPropagated"
-          } =
-            [ qtbase.dev ];
           substitutions = {
             inherit debug;
             fix_qmake_libtool = ../hooks/fix-qmake-libtool.sh;
```
