From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: remove and mitigate `__attrsFailEvaluation`
Date: Thu, 04 Jul 2024 17:05:44 +0000
Message-ID: <324619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324619
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all related to the following PR:
- https://github.com/NixOS/nixpkgs/pull/269356

# [`__attrsFailEvaluation`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix)

From [`pkgs/top-level/release-attrpaths-superset.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix#L96), written by `@amjoseph-nixpkgs` ([now deleted](https://github.com/NixOS/nixpkgs/issues/284796)).

> `__attrsFailEvaluation` is a temporary workaround to get top-level eval to succeed (under `builtins.tryEval`) for the entire packageset, without deep invasive changes into individual packages.
>
> Now that [CI has been added](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/release/default.nix), ensuring that top-level eval will not be broken by any new commits, you should not add any new occurrences of `__attrsFailEvaluation`, and should remove them wherever you are able to (doing so will likely require deep adjustments within packages). Once all of the uses of `__attrsFailEvaluation` are removed, it will be deleted from the routine below.
>
> In the meantime, the intended semantics are that an attrpath rooted at `pkgs` is part of the (unfiltered) release jobset if and only if all of the following are true:
>
> 1. The first component of the attrpath is not in `excluded-toplevel-attrs`.
> 2. No attrname in the attrpath belongs to the list of forbidden attrnames `excluded-attrnames-at-any-depth`.
> 3. The attrpath leads to a value for which `lib.isDerivation` is `true`.
> 4. No proper prefix of the attrpath has `__attrsFailEvaluation = true;`.
> 5. Any proper prefix of the attrpath at which `lib.isDerivation` is `true` also has `__recurseIntoDerivationForReleaseJobs = true;`.
>
> The last condition is unfortunately necessary because there are Hydra release job names which have proper prefixes which are attrnames of derivations (!). We should probably restructure the job tree so that this is not the case.

- #319147
- #319220
- #323854
- #323857
- #323860
- #323865
- #323867
- #323868
- #324622
- #324633
- #324675
- #324680
- #324682
- #324685
- #324688
- #324691

More to come, maybe.

# [`excluded-toplevel-attrs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix#L38)

From [`pkgs/top-level/release-attrpaths-superset.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix#L96), written by `@amjoseph-nixpkgs` ([now deleted](https://github.com/NixOS/nixpkgs/issues/284796)).

> No release package attrpath may have any of these attrnames as its initial component.
>
> If you can find a way to remove any of these entries without causing CI to fail, please do so.

* [ ] `__splicedPackages`
* [ ] `pkgsBuildBuild`
* [ ] `pkgsBuildHost`
* [ ] `pkgsBuildTarget`
* [ ] `pkgsHostHost`
* [ ] `pkgsHostTarget`
* [ ] `pkgsTargetTarget`
* [ ] `buildPackages`
* [ ] `targetPackages`
* [ ] `pkgsLLVM`
* [ ] `pkgsMusl`
* [ ] `pkgsStatic`
* [ ] `pkgsCross`
* [ ] `pkgsx86_64Darwin`
* [ ] `pkgsi686Linux`
* [ ] `pkgsLinux`
* [ ] `pkgsExtraHardening`

# [`excluded-attrnames-at-any-depth`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix#L69)

From [`pkgs/top-level/release-attrpaths-superset.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release-attrpaths-superset.nix#L96), written by `@amjoseph-nixpkgs` ([now deleted](https://github.com/NixOS/nixpkgs/issues/284796)).

> No release package attrname may have any of these at a component anywhere in its attrpath. These are the names of gigantic top-level attrsets that have leaked into so many sub-packagesets that it's easier to simply exclude them entirely.
> 
> If you can find a way to remove any of these entries without causing CI to fail, please do so.

* [ ] `lib`
* [ ] `override`
* [ ] `__functor`
* [ ] `__functionArgs`
* [ ] `__splicedPackages`
* [ ] `newScope`
* [ ] `scope`
* [ ] `pkgs`
* [x] `test-pkgs` #324696
* [x] `buildHaskellPackages` #324691 
* [x] `buildPackages` #324696
* [x] `buildFreebsd` #324696
* [x] `generateOptparseApplicativeCompletions` #324691 
* [ ] `callPackage`
* [ ] `mkDerivation`
* [ ] `overrideDerivation`
* [ ] `overrideScope`
* [ ] `overrideScope'`

Special case: `lib/types.nix` leaks into a lot of NixOS-related derivations, and does not eval deeply.

* [ ] `type`

# `__recurseIntoDerivationForReleaseJobs`

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/test/default.nix#L132-L136

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/all-packages.nix#L15766

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/all-packages.nix#L23787

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/all-packages.nix#L30260

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/coq-packages.nix#L223

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/linux-kernels.nix#L680

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/pkg-config/tests.nix#L20

https://github.com/NixOS/nixpkgs/blob/a1ecdd6b1ad1dcf345ca0a83e9a96b391e951544/pkgs/top-level/release-python.nix#L31

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324619
