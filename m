From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `glibc_multi` has binaries with wrong architecture when cross compiling
Date: Tue, 03 Dec 2024 16:51:49 +0000
Message-ID: <360552.c2515090656@nixpkgs.nixlore.dev>
In-Reply-To: <360552@nixpkgs.nixlore.dev>
References: <360552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360552#issuecomment-2515090656
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue appears to be that
```shell
$ nix eval --file . pkgsCross.raspberryPi.buildPackages.pkgsi686Linux.stdenv.hostPlatform.system
"armv6l-linux"
```
is definitely wrong, it should obviously be `"i686-linux". This appears to be this issue: #212494.

I believe this happends because `nixpkgsFun` (found in `pkgs/top-level/default.nix`) is broken when used from `buildPackages`, and applies a wrong `crossSystem`. This can be observed with the following experiment:

```diff
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 5c224802d5bf..90a1cd2d352e 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -125,7 +125,10 @@ in let
   # via `evalModules` is not idempotent. In other words, if you add `config` to
   # `newArgs`, expect strange very hard to debug errors! (Yes, I'm speaking from
   # experience here.)
-  nixpkgsFun = newArgs: import ./. (args // newArgs);
+  nixpkgsFun = {
+    inherit args;
+    __functor = _: newArgs: import ./. (args // newArgs);
+  };
 
   # Partially apply some arguments for building bootstraping stage pkgs
   # sets. Only apply arguments which no stdenv would want to override.
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 78c22d4f70e2..8b1a177886d6 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -252,7 +252,7 @@ let
 
     # All packages built for i686 Linux.
     # Used by wine, firefox with debugging version of Flash, ...
-    pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then nixpkgsFun {
+    pkgsi686Linux = if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then builtins.trace nixpkgsFun.args.crossSystem.config (nixpkgsFun {
       overlays = [ (self': super': {
         pkgsi686Linux = super';
       })] ++ overlays;
@@ -262,7 +262,7 @@ let
           cpu = lib.systems.parse.cpuTypes.i686;
         });
       };
-    } else throw "i686 Linux package set can only be used with the x86 family.";
+    }) else throw "i686 Linux package set can only be used with the x86 family.";
 
     # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
     pkgsx86_64Darwin = if stdenv.hostPlatform.isDarwin then nixpkgsFun {
```
(I did this on 055d17f425f8b827177ce2fb87c6e7b9b9e21ddb for reference.)

```shell
$ nix eval --file . pkgsCross.raspberryPi.buildPackages.pkgsi686Linux.stdenv.hostPlatform.system
trace: armv6l-unknown-linux-gnueabihf
"armv6l-linux"
```

Based on this I found #303849, which does appear to fix this issue. I will do some more comprehensive testing and post the results in #212494.

EDIT: It does not completely fix it unfortuntately, see https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-2515294588
