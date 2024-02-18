From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: add version details based on TLPDB metatada
Date: Sun, 18 Feb 2024 14:37:23 +0000
Message-ID: <289759.patch.5a69c79744c1@nixpkgs.nixlore.dev>
In-Reply-To: <289759@nixpkgs.nixlore.dev>
References: <289759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289759/commits/5a69c79744c1db660592b1753156074ba8dd0c84
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix             | 2 +-
 pkgs/tools/typesetting/tex/texlive/build-tex-env.nix   | 8 ++++++--
 pkgs/tools/typesetting/tex/texlive/default.nix         | 6 ++++--
 pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix | 2 +-
 4 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 81cf58783ee2..f77204d628ff 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -16,7 +16,7 @@
 let
   withSystemLibs = map (libname: "--with-system-${libname}");
 
-  year = toString ((import ./tlpdb.nix)."00texlive.config").year;
+  year = toString tlpdb."00texlive.config".year;
   version = year; # keep names simple for now
 
   # detect and stop redundant rebuilds that may occur when building new fixed hashes
diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 73e69578dc9f..54fb0019aef7 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -110,8 +110,10 @@ let
   # and ignoring luatex, perl, and shell scripts (those must be patched using postFixup)
   needsGhostscript = lib.any (p: lib.elem p.pname [ "context" "dvipdfmx" "latex-papersize" "lyluatex" ]) pkgList.bin;
 
-  name = if __combine then "texlive-${__extraName}-${bin.texliveYear}${__extraVersion}" # texlive.combine: old name name
-    else "texlive-${bin.texliveYear}-env";
+  version = if __combine then "${bin.texliveYear}${__extraVersion}" # texlive.combine: old version
+    else bin.texliveYear + "-r" + toString tl."00texlive.config".revision + lib.optionalString tl."00texlive.config".frozen "-final";
+  name = if __combine then "texlive-${__extraName}-${bin.texliveYear}${__extraVersion}" # texlive.combine: old name
+    else "texlive-${version}-env";
 
   texmfdist = (buildEnv {
     name = "${name}-texmfdist";
@@ -194,6 +196,8 @@ let
         (lib.concatMap (n: (pkgList.otherOutputs.${n} or [ ] ++ pkgList.specifiedOutputs.${n} or [ ]))) pkgList.nonEnvOutputs);
     # useful for inclusion in the `fonts.packages` nixos option or for use in devshells
     fonts = "${texmfroot}/texmf-dist/fonts";
+    # keep version available
+    inherit version;
     # support variants attrs, (prev: attrs)
     __overrideTeXConfig = newArgs:
       let appliedArgs = if builtins.isFunction newArgs then newArgs args else newArgs; in
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index cab889f5f8b3..2670004a4038 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -103,7 +103,9 @@ let
       # NOTE: the fixed naming scheme must match generate-fixed-hashes.nix
       // { inherit mirrors pname; fixedHashes = fixedHashes."${pname}-${toString revision}${extraRevision}" or { }; }
       // lib.optionalAttrs (args ? deps) { deps = map (n: tl.${n}) (args.deps or [ ]); })
-  ) overriddenTlpdb;
+  ) (removeAttrs overriddenTlpdb [ "00texlive.config" ])
+  # preserve version info
+  // { "00texlive.config" = overriddenTlpdb."00texlive.config"; };
 
   # function for creating a working environment
   buildTeXEnv = import ./build-tex-env.nix {
@@ -142,7 +144,7 @@ let
     (builtins.groupBy (p: p.pname) pkgs);
 
   # export TeX packages as { pkgs = [ ... ]; } in the top attribute set
-  allPkgLists = lib.mapAttrs (n: drv: { pkgs = toTLPkgList drv; }) tl;
+  allPkgLists = lib.mapAttrs (n: drv: { pkgs = toTLPkgList drv; }) (removeAttrs tl [ "00texlive.config" ]);
 
   # function for creating a working environment from a set of TL packages
   # now a legacy wrapper around buildTeXEnv
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
index 248817c17d41..7b5b139a72d5 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
@@ -20,7 +20,7 @@ let
            in if binNotFormats != [] then attrs // { binfiles = binNotFormats; } else removeAttrs attrs [ "binfiles" ]
       else attrs);
 
-    orig = removeFormatLinks (removeAttrs oldTlpdb [ "00texlive.config" ]);
+    orig = removeFormatLinks oldTlpdb;
 
 in lib.recursiveUpdate orig rec {
   #### overrides of texlive.tlpdb
