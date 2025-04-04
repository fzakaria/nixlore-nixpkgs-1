From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: use GNU bintools for extractCmd
Date: Fri, 04 Apr 2025 00:48:08 +0000
Message-ID: <379014.c2777298102@nixpkgs.nixlore.dev>
In-Reply-To: <379014@nixpkgs.nixlore.dev>
References: <379014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379014#issuecomment-2777298102
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch:

```
diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 79c43de2fa47..901bfdc55638 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -5,8 +5,7 @@
   dieHook,
   writeShellScript,
   tests,
-  cc ? targetPackages.stdenv.cc,
-  bintools,
+  cc ? targetPackages.gnuStdenv.cc,
   sanitizers ? [ ],
 }:

@@ -26,7 +25,7 @@ makeSetupHook {
   passthru = {
     # Extract the function call used to create a binary wrapper from its embedded docstring
     extractCmd = writeShellScript "extract-binary-wrapper-cmd" ''
-      ${bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
+      ${cc.bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
     '';

     tests = tests.makeBinaryWrapper;
```

I get the following error:

```
$ nix build --file . firefox -L
error:
       … while evaluating a branch condition
         at /Users/ihrachys/src/nixpkgs/extractCmd-wrapper-use-gnu-bintools/pkgs/stdenv/booter.nix:107:9:
          106|       thisStage =
          107|         if args.__raw or false then
             |         ^
          108|           args'

       … in the right operand of the update (//) operator
         at /Users/ihrachys/src/nixpkgs/extractCmd-wrapper-use-gnu-bintools/pkgs/stdenv/booter.nix:90:44:
           89|     # for the final stage.
           90|     { allowCustomOverrides = index == 1; } // (stageFun prevStage)
             |                                            ^
           91|   ) (lib.lists.reverseList stageFuns);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: nothing in the Darwin bootstrap should depend on GNU binutils
```

And this works:

```
diff --git a/pkgs/by-name/ma/makeBinaryWrapper/package.nix b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
index 79c43de2fa47..749851d547e2 100644
--- a/pkgs/by-name/ma/makeBinaryWrapper/package.nix
+++ b/pkgs/by-name/ma/makeBinaryWrapper/package.nix
@@ -6,7 +6,6 @@
   writeShellScript,
   tests,
   cc ? targetPackages.stdenv.cc,
-  bintools,
   sanitizers ? [ ],
 }:

@@ -26,7 +25,7 @@ makeSetupHook {
   passthru = {
     # Extract the function call used to create a binary wrapper from its embedded docstring
     extractCmd = writeShellScript "extract-binary-wrapper-cmd" ''
-      ${bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
+      ${targetPackages.gnuStdenv.cc.bintools.targetPrefix}strings -dw "$1" | sed -n '/^makeCWrapper/,/^$/ p'
     '';

     tests = tests.makeBinaryWrapper;
```

Pushing the latter.
