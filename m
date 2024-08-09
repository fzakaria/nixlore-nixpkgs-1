From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stats: build from source
Date: Fri, 09 Aug 2024 22:22:48 +0000
Message-ID: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

@NixOS/darwin-maintainers Hey folks! I need a bit of helping hand, I think I *almost* have everything done for `stats` to be build from source but I'm struggling with an error that I have no idea how to fix

  Build log:

- 
```console
$ nix-build -A stats
...
Running phase: unpackPhase
unpacking source archive /nix/store/az200p1ssqh25k1flyfrvcsfxq5sgh9d-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/az200p1ssqh25k1flyfrvcsfxq5sgh9d-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
Running phase: patchPhase
applying patch /nix/store/1f188qaadrz743a65n5y7lkfxhms81gc-0001-Fixup-Makefile.patch
patching file Makefile
evaling implicit 'postPatch' string hook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/fyjay93q3dq2hx3dhx7zhr8kyjnkh9m8-bash-5.2p26/bin/bash
Actual version is: 582
Next version is: 583
Exporting application archive...
warning: destination option not implemented
warning: object version 54 may be unsupported
warning: unhandled Project key packageReferences
warning: unhandled ShellScriptBuildPhase key alwaysOutOfDate
warning: unhandled ShellScriptBuildPhase key inputFileListPaths
warning: unhandled ShellScriptBuildPhase key outputFileListPaths
warning: unhandled ShellScriptBuildPhase key alwaysOutOfDate
warning: unhandled ShellScriptBuildPhase key inputFileListPaths
warning: unhandled ShellScriptBuildPhase key outputFileListPaths
warning: unhandled NativeTarget key packageProductDependencies
warning: unhandled NativeTarget key packageProductDependencies
warning: unhandled NativeTarget key packageProductDependencies
Build settings from the command line:
    DERIVED_DATA_DIR=.
    SDKROOT=MacOSX11.0

=== BUILD TARGET Kit OF PROJECT Stats WITH CONFIGURATION Release ===

Check dependencies
warning: unable to find Swift libraries

Write auxiliary files
/bin/mkdir -p ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit-own-target-headers.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit-all-target-headers.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit-all-non-framework-target-headers.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit-generated-files.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Kit-project-headers.hmap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/module.modulemap
/bin/mkdir -p ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit-OutputFileMap.json
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/unextended-module.modulemap
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/unextended-module-overlay.yaml
write-file ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.LinkFileList

Create product structure

CpHeader ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Products/Release/Kit.bundle/Contents/PrivateHeaders/Kit.h '/private/tmp/nix-build-stats-2.11.5.drv-0/source/Kit/Supporting Files/Kit.h'
    cd /private/tmp/nix-build-stats-2.11.5.drv-0/source
    export DEVELOPER_DIR=/nix/store/60n185lykh89xmvmjl4nd6difsfa4bi3-xcodebuild-0.1.2-pre
    export PATH=/nix/store/kdiiaab1y56f0a6q3417wvb9ypl0wv2w-Platforms/MacOSX.platform/Developer/usr/bin:/nix/store/kdiiaab1y56f0a6q3417wvb9ypl0wv2w-Platforms/MacOSX.platform/usr/local/bin:/nix/store/kdiiaab1y56f0a6q3417wvb9ypl0wv2w-Platforms/MacOSX.platform/usr/bin:/nix/store/kdiiaab1y56f0a6q3417wvb9ypl0wv2w-Platforms/MacOSX.platform/usr/local/bin:/nix/store/3lbn1q3bbyxmfa59zwxk8g8952nl132p-Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/3lbn1q3bbyxmfa59zwxk8g8952nl132p-Toolchains/XcodeDefault.xctoolchain/usr/libexec:/nix/store/60n185lykh89xmvmjl4nd6difsfa4bi3-xcodebuild-0.1.2-pre/usr/bin:/nix/store/60n185lykh89xmvmjl4nd6difsfa4bi3-xcodebuild-0.1.2-pre/usr/local/bin:/nix/store/60n185lykh89xmvmjl4nd6difsfa4bi3-xcodebuild-0.1.2-pre/Tools:/nix/store/ncswzgmmm16xfckcrj9k57jx1yfp326y-ditto-impure-darwin/bin:/nix/store/ajjyja98l3xa05w6rvrzi14arj23g4sd-create-dmg-1.2.2/bin:/nix/store/60n185lykh89xmvmjl4nd6difsfa4bi3-xcodebuild-0.1.2-pre/bin:/nix/store/3lbn1q3bbyxmfa59zwxk8g8952nl132p-Toolchains/XcodeDefault.xctoolchain/bin:/nix/store/wsgvg07q93xmaqp6ln58kzr75rg6jm40-clang-wrapper-16.0.6/bin:/nix/store/xdw9w5y9xdjways9xzs7r02zdmky4bim-clang-16.0.6/bin:/nix/store/7k0qi2r54imwjfs2bklg7fv0mn5jglil-coreutils-9.5/bin:/nix/store/58jqw1w9kj3xm10jfgpr7n9rkvx3p2cy-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/5nwhbvfxfhdz9192ihsjpqbsr5vvhbsk-cctools-binutils-darwin-1010.6/bin:/nix/store/y01yv3ylb4zyadnh8cmpv3h8j0vw9slx-findutils-4.10.0/bin:/nix/store/pj9qh3y52knawg34qfnk9nq1kk12lh48-diffutils-3.10/bin:/nix/store/0x1mwb2bl2mjm658kcciwyg7n5avzvfp-gnused-4.9/bin:/nix/store/5g9xsw7dyihfh1kcf73nqqrla3zyy3r0-gnugrep-3.11/bin:/nix/store/ssprxb26mz01akbhlswdb7nbc30iyjjh-gawk-5.2.2/bin:/nix/store/lzndf97akrpmd3vjdq06xzwk8fnjc4j7-gnutar-1.35/bin:/nix/store/ynhzyabgbx6fz49sy944ws9wnskangxc-gzip-1.13/bin:/nix/store/ci1mxirfvn961zh3m4w9mr513ii7s2lz-bzip2-1.0.8-bin/bin:/nix/store/6gylp4vygmsm12rafhzvklrfkbhwwq40-gnumake-4.4.1/bin:/nix/store/fyjay93q3dq2hx3dhx7zhr8kyjnkh9m8-bash-5.2p26/bin:/nix/store/ga67f01j6g0qq7y9flgf3fzr1lbdi58y-patch-2.7.6/bin:/nix/store/6rk472mwpc5zwfhh6siyycl28y2baqrf-xz-5.6.2-bin/bin:/nix/store/apqqsrdg6xsz9icx04siw3l4z9yrxws3-file-5.45/bin
    builtin-copy -resolve-src-symlinks -exclude .DS_Store -exclude CVS -exclude .svn -exclude .git -exclude .hg /private/tmp/nix-build-stats-2.11.5.drv-0/source/Kit/Supporting Files/Kit.h ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Products/Release/Kit.bundle/Contents/PrivateHeaders

Ditto ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Products/Release/Kit.bundle/Contents/Modules/Kit.swiftmodule/arm64.swiftmodule ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.swiftmodule
    cd /private/tmp/nix-build-stats-2.11.5.drv-0/source
    /usr/bin/ditto -rsrc ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.swiftmodule ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Products/Release/Kit.bundle/Contents/Modules/Kit.swiftmodule/arm64.swiftmodule
ditto: Cannot get the real path for source './Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.swiftmodule'

** BUILD FAILED **

The following build commands failed:
    Ditto ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Products/Release/Kit.bundle/Contents/Modules/Kit.swiftmodule/arm64.swiftmodule ./Stats-bkfkssqxiuvzqubnwpwicsycxaul/Build/Intermediates/Stats.build/Release/Kit.build/Objects-normal/arm64/Kit.swiftmodule
(1 failure)
make: *** [Makefile:17: archive] Error 1
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333546
base-commit: 03158cb739fc4a09babe7949900bfc221871d642
