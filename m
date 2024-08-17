From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] cudnn: Fix referring to deprecated alias
Date: Sat, 17 Aug 2024 15:29:02 +0000
Message-ID: <335400.c2294891156@nixpkgs.nixlore.dev>
In-Reply-To: <335400@nixpkgs.nixlore.dev>
References: <335400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335400#issuecomment-2294891156
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking this also as an opportunity to show how very useless `nix`'s `--show-trace` is here:

The relevant file that needed to be changed appears nowhere in the stack trace, nor did `cudnn` (at least it was mentioned in `of the derivation 'cudnn-8.9.7.29'`, but that one's `nativeBuildInputs` are also to be found in a file that doesn't appear in the trace, namely `pkgs/development/cuda-modules/generic-builders/manifest.nix`).

```
# NIX_ABORT_ON_WARN=true NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=. nix-instantiate -A cudaPackages.cudnn --show-trace
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
error:
       … while evaluating the attribute 'nativeBuildInputs' of the derivation 'cudnn-8.9.7.29'

       at /root/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:333:7:

          332|     // (optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          333|       name =
             |       ^
          334|         let

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /root/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:304:13:

          303|       (map (drv: getDev drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
          304|       (map (drv: getDev drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs'))
             |             ^
          305|       (map (drv: getDev drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))

       … while evaluating call site

       at /root/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:304:18:

          303|       (map (drv: getDev drv.__spliced.buildBuild or drv) (checkDependencyList "depsBuildBuild" depsBuildBuild))
          304|       (map (drv: getDev drv.__spliced.buildHost or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs'))
             |                  ^
          305|       (map (drv: getDev drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))

       … while calling 'getOutput'

       at /root/src/nixpkgs/lib/attrsets.nix:1796:23:

         1795|   */
         1796|   getOutput = output: pkg:
             |                       ^
         1797|     if ! pkg ? outputSpecified || ! pkg.outputSpecified

       … while evaluating call site

       at «none»:0: (source not available)

       … while calling anonymous lambda

       at /root/src/nixpkgs/lib/lists.nix:334:29:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                             ^
          335|

       … while evaluating call site

       at /root/src/nixpkgs/lib/lists.nix:334:32:

          333|   */
          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                ^
          335|

       … while calling anonymous lambda

       at /root/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:278:15:

          277|     imap1
          278|       (index: dep:
             |               ^
          279|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep

       … while evaluating call site

       at /root/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:279:12:

          278|       (index: dep:
          279|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
             |            ^
          280|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep

       … while calling 'isDerivation'

       at /root/src/nixpkgs/lib/attrsets.nix:1283:5:

         1282|   isDerivation =
         1283|     value: value.type or null == "derivation";
             |     ^
         1284|

       … while evaluating call site

       at /root/src/nixpkgs/pkgs/development/cuda-modules/aliases.nix:13:5:

           12|   autoAddDriverRunpath =
           13|     mkRenamed "autoAddDriverRunpath" "pkgs.autoAddDriverRunpath"
             |     ^
           14|       final.pkgs.autoAddDriverRunpath; # Added 2024-03-30

       … while calling 'mkRenamed'

       at /root/src/nixpkgs/pkgs/development/cuda-modules/aliases.nix:5:23:

            4|   mkRenamed =
            5|     oldName: newName: newPkg:
             |                       ^
            6|     final.lib.warn "cudaPackages.${oldName} is deprecated, use ${newName} instead" newPkg;

       … while evaluating call site

       at /root/src/nixpkgs/pkgs/development/cuda-modules/aliases.nix:6:5:

            5|     oldName: newName: newPkg:
            6|     final.lib.warn "cudaPackages.${oldName} is deprecated, use ${newName} instead" newPkg;
             |     ^
            7| in

       … while calling anonymous lambda

       at /root/src/nixpkgs/lib/trivial.nix:702:10:

          701|     if lib.elem (builtins.getEnv "NIX_ABORT_ON_WARN") ["1" "true" "yes"]
          702|     then msg: builtins.trace "warning: ${msg}" (abort "NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.")
             |          ^
          703|     else msg: builtins.trace "warning: ${msg}";

       error: evaluation aborted with the following error message: 'NIX_ABORT_ON_WARN=true; warnings are treated as unrecoverable errors.'
```
