From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Tue, 06 Aug 2024 13:33:36 +0000
Message-ID: <332629.c2271309035@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629#issuecomment-2271309035
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `lspce-module` have any use outside of `emacs.pkgs`?

I do not think so.

> I don't think it should live in `by-name`?

Agreed.

---

I will add some context.

The motivation of this PR is to make users be able to override `lspce`.

This PR provides one possible implementation.  https://github.com/NixOS/nixpkgs/pull/329709 is another possible implementation.  The code to override `lspce` of these two methods are very similar.

Note that there is yet another implementation: rewriting `lspce` with `finalAttrs`.  This method needs https://github.com/NixOS/nixpkgs/pull/330589.

```patch
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -8,12 +8,9 @@
   yasnippet,
 }:
 
-let
-  lspce-module = callPackage ./module.nix { };
-in
-melpaBuild {
+melpaBuild (finalAttrs: {
   pname = "lspce";
-  inherit (lspce-module) version src meta;
+  inherit (finalAttrs.passthru.lspce-module) version src meta;
 
   packageRequires = [
     f
@@ -22,13 +19,13 @@ melpaBuild {
   ];
 
   # to compile lspce.el, it needs lspce-module.so
-  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
+  files = ''(:defaults "${lib.getLib finalAttrs.passthru.lspce-module}/lib/lspce-module.*")'';
 
   passthru = {
-    inherit lspce-module;
+    lspce-module = callPackage ./module.nix { };
     updateScript = nix-update-script {
       attrPath = "emacsPackages.lspce.lspce-module";
       extraArgs = [ "--version=branch" ];
     };
   };
-}
+})
```

The code to override `lspce` is like this:

```nix
emacs.pkgs.lspce.overrideAttrs (old: {
  passthru = old.passthru // {
    lspce-module = old.passthru.lspce-module.overrideAttrs {
      version = ...;
      src = ...;
      ...
    };
  };
})
```

If `lspce-module` is moved out of `passthru`, the rewrite looks like:

```patch
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -8,12 +8,9 @@
   yasnippet,
 }:
 
-let
-  lspce-module = callPackage ./module.nix { };
-in
-melpaBuild {
+melpaBuild (finalAttrs: {
   pname = "lspce";
-  inherit (lspce-module) version src meta;
+  inherit (finalAttrs.lspce-module) version src meta;
 
   packageRequires = [
     f
@@ -22,13 +19,14 @@ melpaBuild {
   ];
 
   # to compile lspce.el, it needs lspce-module.so
-  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
+  files = ''(:defaults "${lib.getLib finalAttrs.lspce-module}/lib/lspce-module.*")'';
+
+  lspce-module = callPackage ./module.nix { };
 
   passthru = {
-    inherit lspce-module;
     updateScript = nix-update-script {
       attrPath = "emacsPackages.lspce.lspce-module";
       extraArgs = [ "--version=branch" ];
     };
   };
-}
+})
```

And the override code is simpler:

```nix
emacs.pkgs.lspce.overrideAttrs (old: {
  lspce-module = old.lspce-module.overrideAttrs {
    version = ...;
    src = ...;
    ...
  };
})
```
