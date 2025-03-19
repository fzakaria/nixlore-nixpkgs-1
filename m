From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: remove stdenv fully
Date: Wed, 19 Mar 2025 21:07:40 +0000
Message-ID: <391178.c2738115575@nixpkgs.nixlore.dev>
In-Reply-To: <391178@nixpkgs.nixlore.dev>
References: <391178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391178#issuecomment-2738115575
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[+] ~/proj/nix/nixpkgs% nix-instantiate . -A pkgsCross.x86_64-freebsd.qt6Packages.accounts-qt                                                                                                                                                                                                        audrey@daisy [02:06:58 PM]
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:306:7:
          305|     if missingArgs == { } then
          306|       makeOverridable f allArgs
             |       ^
          307|     # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/audrey/proj/nix/nixpkgs/lib/customisation.nix:173:7:
          172|       in
          173|       if isAttrs result then
             |       ^
          174|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Accessing the invalid property
[+] ~/proj/nix/nixpkgs% git diff                                                                                                                                                                                                                                                                     audrey@daisy [02:07:01 PM]
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index fd3606df0d75..f9a04d3d4e71 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -136,5 +136,5 @@ makeScopeWithSplicing' {
   });
 } // lib.optionalAttrs config.allowAliases {
   # when removing, don't forget to remove a workaround in `pkgs/kde/default.nix`
-  stdenv = lib.warn "qt6Packages.stdenv is deprecated. Use stdenv instead." stdenv; # Added for 25.05
+  stdenv = throw "Accessing the invalid property";
 }
[+] ~/proj/nix/nixpkgs% git status                                                                                                                                                                                                                                                                   audrey@daisy [02:07:08 PM]
On branch master
Your branch is up to date with 'upstream/master'.

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   pkgs/top-level/qt6-packages.nix

no changes added to commit (use "git add" and/or "git commit -a")
[+] ~/proj/nix/nixpkgs% git rev-parse HEAD                                                                                                                                                                                                                                                           audrey@daisy [02:07:13 PM]
7fdcf460054eb871ff8cc12aa1b7e7c561911d2e
[+] ~/proj/nix/nixpkgs%                                                                                                                                                                                                                                                                              audrey@daisy [02:07:13 PM]
```
Did you mean something else?
