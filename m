From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melpa-packages: remove condition about null in helper functions
Date: Sat, 14 Sep 2024 22:34:53 +0000
Message-ID: <341923.patch.f739c0bbd8c1@nixpkgs.nixlore.dev>
In-Reply-To: <341923@nixpkgs.nixlore.dev>
References: <341923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341923/commits/f739c0bbd8c177af36eaaa31849b7fc71b0f8295
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow up of [1].  With that PR applied, packages will not
be null.

[1]: https://github.com/NixOS/nixpkgs/pull/83378
---
 .../emacs/elisp-packages/melpa-packages.nix      | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 3b5dd1c2912b..f875ada48e6a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -31,36 +31,34 @@ in
 { lib, pkgs }: variant: self:
 let
   dontConfigure = pkg:
-    if pkg != null then pkg.override (args: {
+    pkg.override (args: {
       melpaBuild = drv: args.melpaBuild (drv // {
         dontConfigure = true;
       });
-    }) else null;
+    });
 
   markBroken = pkg:
-    if pkg != null then pkg.override (args: {
+    pkg.override (args: {
       melpaBuild = drv: args.melpaBuild (drv // {
         meta = (drv.meta or { }) // { broken = true; };
       });
-    }) else null;
+    });
 
   externalSrc = pkg: epkg:
-    if pkg != null then pkg.override (args: {
+    pkg.override (args: {
       melpaBuild = drv: args.melpaBuild (drv // {
         inherit (epkg) src version;
 
         propagatedUserEnvPkgs = [ epkg ];
       });
-    }) else null;
+    });
 
   buildWithGit = pkg: pkg.overrideAttrs (attrs: {
     nativeBuildInputs =
       (attrs.nativeBuildInputs or [ ]) ++ [ pkgs.git ];
   });
 
-  fix-rtags = pkg:
-    if pkg != null then dontConfigure (externalSrc pkg pkgs.rtags)
-    else null;
+  fix-rtags = pkg: dontConfigure (externalSrc pkg pkgs.rtags);
 
   generateMelpa = lib.makeOverridable ({ archiveJson ? defaultArchive
                                        }:
