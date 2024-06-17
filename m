From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: remove redundant let binding
Date: Mon, 17 Jun 2024 18:25:09 +0000
Message-ID: <318742.r2123595902@nixpkgs.nixlore.dev>
In-Reply-To: <318742@nixpkgs.nixlore.dev>
References: <318742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318742#pullrequestreview-2123595902
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified locally that:
```
$ git show --ignore-space-change
commit 28d29422b25062e8fd558b00b602f5581918cdb4
Author: José Luis Lafuente <jl@lafuente.dev>
Date:   Mon Jun 10 11:14:47 2024 +0200

    openjdk22: remove redundant let binding
    
    With the new `mkDerivation (finalAttrs: {})` pattern, the
    ```
    let openjdk = ... ; in
    openjdk
    ```
    is no longer necessary

diff --git a/pkgs/development/compilers/openjdk/22.nix b/pkgs/development/compilers/openjdk/22.nix
index 9cdec758544c..97d1a3b3b44d 100644
--- a/pkgs/development/compilers/openjdk/22.nix
+++ b/pkgs/development/compilers/openjdk/22.nix
@@ -59,8 +59,9 @@ let
 
   # when building a headless jdk, also bootstrap it with a headless jdk
   openjdk-bootstrap = openjdk22-bootstrap.override { gtkSupport = !headless; };
+in
 
-  openjdk = stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openjdk" + lib.optionalString headless "-headless";
   inherit version;
 
@@ -272,6 +273,4 @@ let
 
     inherit gtk3;
   };
-  });
-in
-openjdk
+})
```
Also Ofborg says there is no difference in the final evaluation.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
