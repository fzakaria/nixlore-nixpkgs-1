From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 08:02:47 +0000
Message-ID: <301472.patch.c5702a7f6fd3@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472/commits/c5702a7f6fd31b39b274fdf96c058dd8cb50be73
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix                                   | 6 ++++--
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 61964d466781..dd58de08255f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -744,6 +744,9 @@ let
           t' = opt.options.type;
           mergedType = t.typeMerge t'.functor;
           typesMergeable = mergedType != null;
+          applySet = if (bothHave "apply")
+                        then { apply = value: opt.options.apply (res.apply value); }
+                        else {};
           typeSet = if (bothHave "type") && typesMergeable
                        then { type = mergedType; }
                        else {};
@@ -752,7 +755,6 @@ let
       if bothHave "default" ||
          bothHave "example" ||
          bothHave "description" ||
-         bothHave "apply" ||
          (bothHave "type" && (! typesMergeable))
       then
         throw "The option `${showOption loc}' in `${opt._file}' is already declared in ${showFiles res.declarations}."
@@ -772,7 +774,7 @@ let
                 then [opt.pos]
                 else [{ file = opt._file; line = null; column = null; }]);
             options = submodules;
-          } // typeSet
+          } // applySet // typeSet
     ) { inherit loc; declarations = []; declarationPositions = []; options = []; } opts;
 
   /* Merge all the definitions of an option to produce the final
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 858f1d2a6138..9637c80f652e 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -407,6 +407,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - A stdenv's default set of hardening flags can now be set via its `bintools-wrapper`'s `defaultHardeningFlags` argument. A convenient stdenv adapter, `withDefaultHardeningFlags`, can be used to override an existing stdenv's `defaultHardeningFlags`.
 
+- The `apply` function passed to `mkOption` is now mergeable. This allows for accessing the previous value of the option, similar to the `prev`/`super` argument in `overlays`, `override` and `overrideAttrs`.
+
 - `libass` now uses the native CoreText backend on Darwin, which may fix subtitle rendering issues with `mpv`, `ffmpeg`, etc.
 
 - [Lilypond](https://lilypond.org/index.html) and [Denemo](https://www.denemo.org) are now compiled with Guile 3.0.
