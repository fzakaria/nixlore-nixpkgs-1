From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Wed, 15 May 2024 06:34:50 +0000
Message-ID: <306372.c2111688236@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#issuecomment-2111688236
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken evaluation for the package set on at least aarch64-darwin

aarch64-darwin logs
<pre>
raghavsood@r-mbp-a15> nix-shell -p nixpkgs-review --run "GITHUB_TOKEN=$TOKEN nixpkgs-review pr --post-result 311861"                       ~/r/local/dev/github.com/RaghavSood/nixpkgs
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/311861/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   6b5afbf413cd..979dd1308ebc  master                -> refs/nixpkgs-review/0
   1fe8866947ce..351274bf946b  refs/pull/311861/head -> refs/nixpkgs-review/1
$ git worktree add /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs 979dd1308ebc574742d466941dd65b9f2544f085
Preparing worktree (detached HEAD 979dd1308ebc)
Updating files: 100% (41042/41042), done.
HEAD is now at 979dd1308ebc Merge pull request #311842 from r-ryantm/auto-update/cargo-expand
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
error:
       … while querying the derivation named 'moneydance-2024.1_5118'

       … in the condition of the assert statement

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:352:23:

          351|             drvPath = assert condition; drv.${outputName}.drvPath;
          352|             outPath = assert condition; drv.${outputName}.outPath;
             |                       ^
          353|           } //

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:565:14:

          564|   };
          565|   validity = checkMeta.assertValidity { inherit meta attrs; };
             |              ^
          566|

       … while calling 'assertValidity'

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:501:20:

          500|
          501|   assertValidity = { meta, attrs }: let
             |                    ^
          502|       validity = checkValidity attrs;

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:502:18:

          501|   assertValidity = { meta, attrs }: let
          502|       validity = checkValidity attrs;
             |                  ^
          503|       inherit (validity) valid;

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:400:5:

          399|     in
          400|     attrs:
             |     ^
          401|     # Check meta attribute types first, to make sure it is always called even when there are other issues

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:404:13:

          403|     let
          404|       res = checkMeta (attrs.meta or {});
             |             ^
          405|     in

       … while calling 'checkMeta'

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:375:15:

          374|       [ "key 'meta.${k}' is unrecognized; expected one of: \n  [${concatMapStringsSep ", " (x: "'${x}'") (attrNames metaTypes)}]" ];
          375|   checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |               ^
          376|

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:375:21:

          374|       [ "key 'meta.${k}' is unrecognized; expected one of: \n  [${concatMapStringsSep ", " (x: "'${x}'") (attrNames metaTypes)}]" ];
          375|   checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                     ^
          376|

       … while calling 'optionals'

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/lists.nix:820:5:

          819|     cond:
          820|     elems: if cond then elems else [];
             |     ^
          821|

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:375:60:

          374|       [ "key 'meta.${k}' is unrecognized; expected one of: \n  [${concatMapStringsSep ", " (x: "'${x}'") (attrNames metaTypes)}]" ];
          375|   checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                                                            ^
          376|

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:375:66:

          374|       [ "key 'meta.${k}' is unrecognized; expected one of: \n  [${concatMapStringsSep ", " (x: "'${x}'") (attrNames metaTypes)}]" ];
          375|   checkMeta = meta: optionals config.checkMeta (concatMap (attr: checkMetaAttr attr meta.${attr}) (attrNames meta));
             |                                                                  ^
          376|

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:365:9:

          364|     metaTypes' = mapAttrs (_: t: t.verify) metaTypes;
          365|   in k: v:
             |         ^
          366|     if metaTypes?${k} then

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/check-meta.nix:367:10:

          366|     if metaTypes?${k} then
          367|       if metaTypes'.${k} v then
             |          ^
          368|         [ ]

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/stdenv/generic/meta-types.nix:66:12:

           65|       if t == self.any then isList
           66|       else v: isList v && all verify v;
             |            ^
           67|   };

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/trivial.nix:895:7:

          894|     { # TODO: Should we add call-time "type" checking like built in?
          895|       __functor = self: f;
             |       ^
          896|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:144:34:

          143|       # Re-call the function but with different arguments
          144|       overrideArgs = mirrorArgs (newArgs: makeOverridable f (overrideWith newArgs));
             |                                  ^
          145|       # Change the result of the function call by applying g to it

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/trivial.nix:895:7:

          894|     { # TODO: Should we add call-time "type" checking like built in?
          895|       __functor = self: f;
             |       ^
          896|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:138:16:

          137|     let
          138|       result = f origArgs;
             |                ^
          139|

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/development/compilers/zulu/22.nix:1:1:

            1| { callPackage
             | ^
            2| , enableJavaFX ? false

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/development/compilers/zulu/22.nix:6:1:

            5|
            6| callPackage ./common.nix ({
             | ^
            7|   # Details from https://www.azul.com/downloads/?version=java-22-lts&package=jdk

       … while calling 'callPackageWith'

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:212:35:

          211|   */
          212|   callPackageWith = autoArgs: fn: args:
             |                                   ^
          213|     let

       … from call site

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/trivial.nix:895:7:

          894|     { # TODO: Should we add call-time "type" checking like built in?
          895|       __functor = self: f;
             |       ^
          896|       __functionArgs = args;

       … while calling anonymous lambda

         at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/lib/customisation.nix:136:17:

          135|     in
          136|     mirrorArgs (origArgs:
             |                 ^
          137|     let

       error: function 'anonymous lambda' called with unexpected argument 'openjfx'

       at /Users/raghavsood/.cache/nixpkgs-review/pr-311861/nixpkgs/pkgs/development/compilers/zulu/common.nix:1:1:

            1| { lib
             | ^
            2| , stdenv
</pre>
