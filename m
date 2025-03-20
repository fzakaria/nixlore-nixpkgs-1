From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Thu, 20 Mar 2025 11:42:35 +0000
Message-ID: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the `merge` behavior of some types to return an `enveloping attribute set` instead of the plain `value`
```nix
{
 value = ...;
 # Information about the value. Such as errors, submodule evaluations, attrs, list items, etc. (depends on what is important in the context of this type)
 valueMeta = { ... } ;
}
```
Some examples:
```nix
myEval.options.fileSystems.valueMeta.attrs."/".options
# i.e. sub-options of 'attrsOf submodule' are now actually traversable  
```
This is related to #390952 which exposes the freeform module. After both PRs are merged the module-system should be mostly introspectable within the language and thus also by LSPs.

cc: @inclyc  Do you want to integrate this into nixd after its merged?

## Things done

- [x] Add merge `enveloping` to `attrsOf` `value = ...; valueMeta = { attrs }`
- [x] Add merge `enveloping` to `listOf` `value = ...; valueMeta = { list }`
- [x] Add merge `enveloping` to `submoduleWith` `value = ...; valueMeta = { config, options, .... }`
- [x] migrate merge of `types.either`
- [x] migrate merge of `types.coercedTo`
- [x] Utility for backwards compatible defs checking in terms of the new system `checkDefsForError`

TODO for proof of stability

- [x] Regression test against different lib versions (see **Cross compatibility**)
  - [x] evalModules from this version against types from an older version
  - [x] evalModules from an older version against types from this version
- [x] Manual Performance Comparison of two plain nixos (CI doesn't offer that yet unfortunately) (see **Performance comparison**)
- [x] Performance Comparison if we maintain duplicate v1 code (maybe omit that, only relevant for people using prior evalModules and/or prior types against newer evalModule, newer types;  see [reply](https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2132398896) )

## Performance comparison (plain nixos)

  **Expand**```nix
  nixos = import ./nixos/lib/eval-config.nix {
    modules = [
      {
        fileSystems."/".device = "/dev/null";
        boot.loader.systemd-boot.enable = true;
      }
      {
        nixpkgs.system = "x86_64-linux";
      }
     ];
  };
```
```bash
NIX_SHOW_STATS=1 NIX_SHOW_STATS_PATH=stats.json nix-instantiate ./t.nix -A 'nixos.config.system.build.toplevel' --eval-only > /dev/null
```
I did a run with hyperfine 20 runs with 1 warmup.
CPU stats and time is noisy.

| Key | Before (μ ± SEM) | After (μ ± SEM) | Δ Abs | Δ % |
|-----|------------------|-----------------|--------|------|
| cpuTime | 3.474885179882958 ± 0.024193601265817277 | 3.529527868543352 ± 0.0211241453405698 | 0.054643 | 1.57% |
| envs.bytes | 99463520 ± 0.0 | 100558632 ± 0.0 | 1095112.000000 | 1.10% |
| envs.elements | 7149072 ± 0.0 | 7258437 ± 0.0 | 109365.000000 | 1.53% |
| envs.number | 5283868 ± 0.0 | 5311392 ± 0.0 | 27524.000000 | 0.52% |
| gc.cycles | 3 ± 0.0 | 3 ± 0.0 | 0.000000 | 0.00% |
| gc.heapSize | 520810496 ± 0.0 | 520794112 ± 12494.318721113284 | -16384.000000 | -0.00% |
| gc.totalBytes | 757498767.2380953 ± 1114.0300626548938 | 764052354.2857143 ± 1005.967587149088 | 6553587.047619 | 0.87% |
| list.bytes | 12730752 ± 0.0 | 12722864 ± 0.0 | -7888.000000 | -0.06% |
| list.concats | 159362 ± 0.0 | 159362 ± 0.0 | 0.000000 | 0.00% |
| list.elements | 1591344 ± 0.0 | 1590358 ± 0.0 | -986.000000 | -0.06% |
| nrAvoided | 5341771 ± 0.0 | 5359965 ± 0.0 | 18194.000000 | 0.34% |
| nrExprs | 1408676 ± 0.0 | 1408977 ± 0.0 | 301.000000 | 0.02% |
| nrFunctionCalls | 4602247 ± 0.0 | 4617834 ± 0.0 | 15587.000000 | 0.34% |
| nrLookups | 2839645 ± 0.0 | 2881290 ± 0.0 | 41645.000000 | 1.47% |
| nrOpUpdateValuesCopied | 10480360 ± 0.0 | 10499851 ± 0.0 | 19491.000000 | 0.19% |
| nrOpUpdates | 306034 ± 0.0 | 306096 ± 0.0 | 62.000000 | 0.02% |
| nrPrimOpCalls | 2152319 ± 0.0 | 2150493 ± 0.0 | -1826.000000 | -0.08% |
| nrThunks | 6327944 ± 0.0 | 6434178 ± 0.0 | 106234.000000 | 1.68% |
| sets.bytes | 268536048 ± 0.0 | 270352560 ± 0.0 | 1816512.000000 | 0.68% |
| sets.elements | 15456314 ± 0.0 | 15554996 ± 0.0 | 98682.000000 | 0.64% |
| sets.number | 1327189 ± 0.0 | 1342039 ± 0.0 | 14850.000000 | 1.12% |
| sizes.Attr | 16 ± 0.0 | 16 ± 0.0 | 0.000000 | 0.00% |
| sizes.Bindings | 16 ± 0.0 | 16 ± 0.0 | 0.000000 | 0.00% |
| sizes.Env | 8 ± 0.0 | 8 ± 0.0 | 0.000000 | 0.00% |
| sizes.Value | 24 ± 0.0 | 24 ± 0.0 | 0.000000 | 0.00% |
| symbols.bytes | 1038809 ± 0.0 | 1038915 ± 0.0 | 106.000000 | 0.01% |
| symbols.number | 85670 ± 0.0 | 85678 ± 0.0 | 8.000000 | 0.01% |
| time.cpu | 3.474885179882958 ± 0.024193601265817277 | 3.529527868543352 ± 0.0211241453405698 | 0.054643 | 1.57% |
| time.gc | 1.235095238095238 ± 0.008809601029262603 | 1.297047619047619 ± 0.016255764719671457 | 0.061952 | 5.02% |
| time.gcFraction | 0.3556172479196542 ± 0.002634608218747617 | 0.36726246541562935 ± 0.0030404671592494255 | 0.011645 | 3.27% |
| values.bytes | 251794584 ± 0.0 | 254430240 ± 0.0 | 2635656.000000 | 1.05% |
| values.number | 10491441 ± 0.0 | 10601260 ± 0.0 | 109819.000000 | 1.05% |

If you got any ideas how to further improve the performance, i'm more than thankfull

## Cross compatibility

  **Expand**
Test setup:
I modified the lib/tests/modules/default.nix

We also need to disable all the `valueMeta` tests, they are not expected to work if either the `type` or the `evalModules` doesn't support it.
```
{
  lib ? import ../..,
  modules ? [ ],
}:
let
  thisLib = lib;
  pkgs = import <nixpkgs> {};
  prevNixpkgs = pkgs.fetchgit {
    url = "https://github.com/nixos/nixpkgs.git";
    rev = "98ce1f5ab866f073a94bfa7b0408f83c926a6202";
    hash = "sha256-XbisKB5blkuFbL5EQMVNwRmhQzIZLcXfPtw2zP4dFcM=";
  };
  prevLib = (import prevNixpkgs { }).lib;
in
{
  inherit
    (prevLib.evalModules {
      inherit modules;
      specialArgs.modulesPath = ./.;
      # specialArgs has the highest prio
      # I use that to override the version of 'lib' that the test modules use
      # Example: { lib , ... }: { ... some test }
      specialArgs.lib = thisLib;
    })
    config
    options
    ;
}
```
We can switch around `prevLib.evalModules` and `sepcialArgs.lib = thisLib`
This should work for all test modules that get their `lib.types` from the modules arguments like `{ lib, ... }: { ... test ... }`

This allows me to run our test suite with mismatching versions.

Forward compatibility results:
```
(old) evalModules;
(new) types;
```
```console
$> ./modules.sh 
====== module tests ======
343 Pass
0 Fail
```
Backward compatibility results:
```
(new) evalModules;
(old) types;
```
```console
$> ./modules.sh 
====== module tests ======
343 Pass
0 Fail
```
## Open questions:

- How to implement `addCheck` ? It somehow needs to inject the checking behavior into merge...

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391544
base-commit: dc7a968f7d28877821c5670fda3e3311259fa588
