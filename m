From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Avoid top-level `with ...;` in `pkgs/development/haskell-modules`
Date: Sun, 31 Mar 2024 21:49:54 +0000
Message-ID: <299015.c2028913810@nixpkgs.nixlore.dev>
In-Reply-To: <299015@nixpkgs.nixlore.dev>
References: <299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028913810
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You just encountered the branch at a bad time. We will need a moment to fix eval.

@sternenseemann but are you okay with getting rid of the with? At least in my setup with destroys unbound variable warnings and therefore getting rid of it would be quite beneficial.

Am 31. März 2024 23:06:57 MESZ schrieb Philip Taron ***@***.***>:
>Is it expected that `haskell-updates` fails to `nixpkgs-review`? I see this without any of my refactors.
>
>```
>$ nixpkgs-review rev upstream/haskell-updates -b haskell-updates
>$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs haskell-updates:refs/nixpkgs-review/0
>$ git worktree add /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs 1125177568a762024d594d04e4924521511134b3
>Preparing worktree (detached HEAD 1125177568a7)
>Updating files: 100% (40649/40649), done.
>HEAD is now at 1125177568a7 haskellPackages: regenerate package set based on current config
>$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs nixpkgs-overlays=/tmp/tmpmva809i0 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
>error:
>       … while querying the derivation named 'changelog-d-0.1-git-2816ddb'
>
>       … while calling the 'getAttr' builtin
>
>         at /builtin/derivation.nix:19:19: (source not available)
>
>       … while calling the 'derivationStrict' builtin
>
>         at /builtin/derivation.nix:9:12: (source not available)
>
>       … while evaluating derivation 'changelog-d-0.1-git-2816ddb'
>         whose name attribute is located at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7
>
>       … while evaluating attribute 'buildInputs' of derivation 'changelog-d-0.1-git-2816ddb'
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:378:7:
>
>          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
>          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
>             |       ^
>          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;
>
>       … while evaluating derivation 'cabal-install-parsers-0.6.1.1'
>         whose name attribute is located at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:331:7
>
>       … while evaluating attribute 'propagatedBuildInputs' of derivation 'cabal-install-parsers-0.6.1.1'
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:385:7:
>
>          384|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
>          385|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
>             |       ^
>          386|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;
>
>       … while calling anonymous lambda
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:321:13:
>
>          320|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
>          321|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
>             |             ^
>          322|     ]
>
>       … from call site
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:321:18:
>
>          320|       (map (drv: getDev drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHostPropagated" depsHostHostPropagated))
>          321|       (map (drv: getDev drv.__spliced.hostTarget or drv) (checkDependencyList "propagatedBuildInputs" propagatedBuildInputs))
>             |                  ^
>          322|     ]
>
>       … while calling 'getOutput'
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/lib/attrsets.nix:1762:23:
>
>         1761|   */
>         1762|   getOutput = output: pkg:
>             |                       ^
>         1763|     if ! pkg ? outputSpecified || ! pkg.outputSpecified
>
>       … while calling anonymous lambda
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/lib/lists.nix:334:29:
>
>          333|   */
>          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>             |                             ^
>          335|
>
>       … from call site
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/lib/lists.nix:334:32:
>
>          333|   */
>          334|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
>             |                                ^
>          335|
>
>       … while calling anonymous lambda
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:276:15:
>
>          275|     imap1
>          276|       (index: dep:
>             |               ^
>          277|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
>
>       … from call site
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:277:12:
>
>          276|       (index: dep:
>          277|         if isDerivation dep || dep == null || builtins.isString dep || builtins.isPath dep then dep
>             |            ^
>          278|         else if isList dep then checkDependencyList' ([index] ++ positions) name dep
>
>       … while calling 'isDerivation'
>
>         at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/lib/attrsets.nix:1249:5:
>
>         1248|   isDerivation =
>         1249|     value: value.type or null == "derivation";
>             |     ^
>         1250|
>
>       error: attribute 'Cabal-syntax_3_10_2_0' missing
>
>       at /home/philip/.cache/nixpkgs-review/rev-1125177568a762024d594d04e4924521511134b3/nixpkgs/pkgs/development/haskell-modules/configuration-common.nix:1515:20:
>
>         1514|   cabal-install-parsers = doJailbreak (dontCheck (super.cabal-install-parsers.override {
>         1515|     Cabal-syntax = self.Cabal-syntax_3_10_2_0;
>             |                    ^
>         1516|   }));
>       Did you mean Cabal-syntax_3_10_3_0?
>```
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/299015#issuecomment-2028904939
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
