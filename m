From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: Allow overriding dependencies
Date: Sun, 16 Jun 2024 16:10:37 +0000
Message-ID: <320261.c2171755347@nixpkgs.nixlore.dev>
In-Reply-To: <320261@nixpkgs.nixlore.dev>
References: <320261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320261#issuecomment-2171755347
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > using a named attribute set argument should allow you to pass down the top level args to all the llvm submodules, i think.
>
> This is already happening and I arranged it in #307211 exactly to allow this.

thanks. i didn't see the `@args` in the diff and my tree was not updated with the change.

>
> Unfortunately, if the argument is not named in the parameter set, you cannot `.override` it, you get an error:
>
> ```
> error: function 'anonymous lambda' called with unexpected argument 'foo'
> ```
>
> See for example `nix eval -I nixpkgs=flake:nixpkgs --impure --expr '(import <nixpkgs> {}).llvmPackages.override { foo = 1; }'`.

so it doesn't seem like there are any `...` in the llvm packge set. for example, if i do.
```diff
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index d3b823215c52..0c2267a68205 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -17,6 +17,7 @@
     then null
     else pkgs.bintools
 , darwin
+, ...
 }@args:
 
 let
```
i can run
```
nix-build -E 'with import ./. {}; llvmPackages_12.override { foo = 1; }'
```
just fine.
