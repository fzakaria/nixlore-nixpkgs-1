From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Fix Darwin build on staging-next
Date: Wed, 26 Jun 2024 12:47:43 +0000
Message-ID: <322388.rc1654756229@nixpkgs.nixlore.dev>
In-Reply-To: <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
References: <322388@nixpkgs.nixlore.dev> <322388.patch.c6e9b98725ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322388#discussion_r1654756229
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1362,7 +1434,14 @@ in
> [...]
> -        inherit (prevStage) binutils binutils-unwrapped;
> +        binutils-unwrapped = super.binutils-unwrapped.override {
> +          # GNU binutils tries to avoid causing a rebuild of LLVM by using its source from a previous stage,
> +          # which results in an evaluation error when binutils is disabled in the bootstrap.
> +          # Removing it from `__bootPackages` prevents an evaluation error.
> +          stdenv = self.stdenv // {
> +            __bootPackages = builtins.removeAttrs self.stdenv.__bootPackages [ "binutils-unwrapped" ];
> +          };

  error: attribute '__bootPackages' missing
```
Preparing worktree (detached HEAD cf7e62516195)
Updating files:  21% (9081/41856)
Updating files:  22% (9209/41856)
Updating files:  23% (9627/41856)
Updating files:  24% (10046/41856)
Updating files:  25% (10464/41856)
Updating files:  26% (10883/41856)
Updating files:  27% (11302/41856)
Updating files:  28% (11720/41856)
Updating files:  29% (12139/41856)
Updating files:  30% (12557/41856)
Updating files:  31% (12976/41856)
Updating files:  32% (13394/41856)
Updating files:  33% (13813/41856)
Updating files:  34% (14232/41856)
Updating files:  35% (14650/41856)
Updating files:  36% (15069/41856)
Updating files:  37% (15487/41856)
Updating files:  38% (15906/41856)
Updating files:  39% (16324/41856)
Updating files:  40% (16743/41856)
Updating files:  41% (17161/41856)
Updating files:  41% (17413/41856)
Updating files:  42% (17580/41856)
Updating files:  43% (17999/41856)
Updating files:  44% (18417/41856)
Updating files:  45% (18836/41856)
Updating files:  46% (19254/41856)
Updating files:  47% (19673/41856)
Updating files:  48% (20091/41856)
Updating files:  49% (20510/41856)
Updating files:  50% (20928/41856)
Updating files:  51% (21347/41856)
Updating files:  52% (21766/41856)
Updating files:  53% (22184/41856)
Updating files:  54% (22603/41856)
Updating files:  55% (23021/41856)
Updating files:  56% (23440/41856)
Updating files:  57% (23858/41856)
Updating files:  58% (24277/41856)
Updating files:  59% (24696/41856)
Updating files:  60% (25114/41856)
Updating files:  61% (25533/41856)
Updating files:  61% (25771/41856)
Updating files:  62% (25951/41856)
Updating files:  63% (26370/41856)
Updating files:  64% (26788/41856)
Updating files:  65% (27207/41856)
Updating files:  66% (27625/41856)
Updating files:  67% (28044/41856)
Updating files:  68% (28463/41856)
Updating files:  69% (28881/41856)
Updating files:  70% (29300/41856)
Updating files:  71% (29718/41856)
Updating files:  72% (30137/41856)
Updating files:  73% (30555/41856)
Updating files:  74% (30974/41856)
Updating files:  75% (31392/41856)
Updating files:  76% (31811/41856)
Updating files:  77% (32230/41856)
Updating files:  78% (32648/41856)
Updating files:  79% (33067/41856)
Updating files:  80% (33485/41856)
Updating files:  81% (33904/41856)
Updating files:  82% (34322/41856)
Updating files:  82% (34566/41856)
Updating files:  83% (34741/41856)
Updating files:  84% (35160/41856)
Updating files:  85% (35578/41856)
Updating files:  86% (35997/41856)
Updating files:  87% (36415/41856)
Updating files:  88% (36834/41856)
Updating files:  89% (37252/41856)
Updating files:  90% (37671/41856)
Updating files:  91% (38089/41856)
Updating files:  92% (38508/41856)
Updating files:  93% (38927/41856)
Updating files:  94% (39345/41856)
Updating files:  95% (39764/41856)
Updating files:  96% (40182/41856)
Updating files:  97% (40601/41856)
Updating files:  98% (41019/41856)
Updating files:  99% (41438/41856)
Updating files: 100% (41856/41856)
Updating files: 100% (41856/41856), done.
Automatic merge went well; stopped before committing as requested
error:
       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/stage.nix:289:26:

          288|
          289|     pkgsExtraHardening = nixpkgsFun {
             |                          ^
          290|       overlays = [

       … while calling 'nixpkgsFun'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:128:16:

          127|   # experience here.)
          128|   nixpkgsFun = newArgs: import ./. (args // newArgs);
             |                ^
          129|

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:128:25:

          127|   # experience here.)
          128|   nixpkgsFun = newArgs: import ./. (args // newArgs);
             |                         ^
          129|

       … while calling anonymous lambda

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:19:1:

           18|
           19| { # The system packages will be built on. See the manual for the
             | ^
           20|   # subtle division of labor between these two `*System`s and the three

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:144:4:

          143|
          144| in checked pkgs
             |    ^
          145|

       … while calling anonymous lambda

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:58:108:

           57|     throwIfNot (lib.isList crossOverlays) "The crossOverlays argument to nixpkgs must be a list."
           58|     lib.foldr (x: throwIfNot (lib.isFunction x) "All crossOverlays passed to nixpkgs must be functions.") (r: r) crossOverlays
             |                                                                                                            ^
           59|     ;

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/top-level/default.nix:142:10:

          141|
          142|   pkgs = boot stages;
             |          ^
          143|

       … while calling anonymous lambda

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:42:1:

           41| # other words, this does a foldr not foldl.
           42| stageFuns: let
             | ^
           43|

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:142:4:

          141|
          142| in dfold folder postStage (_: {}) withAllowCustomOverrides
             |    ^
          143|

       … while calling 'dfold'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:60:27:

           59|   */
           60|   dfold = op: lnul: rnul: list:
             |                           ^
           61|     let

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:72:13:

           71|       lapp = lnul cur;
           72|       cur = go lapp 0;
             |             ^
           73|     in cur;

       … while calling 'go'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:63:18:

           62|       len = builtins.length list;
           63|       go = pred: n:
             |                  ^
           64|         if n == len

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:68:18:

           67|           # Note the cycle -- call-by-need ensures finite fold.
           68|           cur  = op pred (builtins.elemAt list n) succ;
             |                  ^
           69|           succ = go cur (n + 1);

       … while calling 'folder'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:89:33:

           88|   # debugging purposes.
           89|   folder = nextStage: stageFun: prevStage: let
             |                                 ^
           90|     args = stageFun prevStage;

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:90:12:

           89|   folder = nextStage: stageFun: prevStage: let
           90|     args = stageFun prevStage;
             |            ^
           91|     args' = args // {

       … while calling anonymous lambda

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:79:23:

           78|   withAllowCustomOverrides = lib.lists.imap1
           79|     (index: stageFun: prevStage:
             |                       ^
           80|       # So true by default for only the first element because one

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/booter.nix:84:11:

           83|       { allowCustomOverrides = index == 1; }
           84|       // (stageFun prevStage))
             |           ^
           85|     (lib.lists.reverseList stageFuns);

       … while calling anonymous lambda

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:1450:4:

         1449|   # This "no-op" stage is just a place to put the assertions about stage6.
         1450|   (prevStage:
             |    ^
         1451|     # previous final stage stdenv:

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:1468:23:

         1467|     assert isBuiltByNixpkgsCompiler prevStage.binutils-unwrapped;
         1468|     assert            isFromNixpkgs prevStage.binutils-unwrapped.src;
             |                       ^
         1469|

       … while calling 'isFromNixpkgs'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:36:19:

           35|
           36|   isFromNixpkgs = pkg: !(isFromBootstrapFiles pkg);
             |                   ^
           37|   isFromBootstrapFiles =

       … from call site

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:36:26:

           35|
           36|   isFromNixpkgs = pkg: !(isFromBootstrapFiles pkg);
             |                          ^
           37|   isFromBootstrapFiles =

       … while calling 'isFromBootstrapFiles'

         at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:38:5:

           37|   isFromBootstrapFiles =
           38|     pkg: pkg.passthru.isFromBootstrapFiles or false;
             |     ^
           39|   isBuiltByNixpkgsCompiler =

       error: attribute '__bootPackages' missing

       at /Users/toonn/.cache/nixpkgs-review/pr-322388-5/nixpkgs/pkgs/stdenv/darwin/default.nix:1442:51:

         1441|           stdenv = self.stdenv // {
         1442|             __bootPackages = builtins.removeAttrs self.stdenv.__bootPackages [ "binutils-unwrapped" ];
             |                                                   ^
         1443|           };
https://github.com/NixOS/nixpkgs/pull/322388 failed to build: Failed to list packages: nix-env failed with exit code 1
```
