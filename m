From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/33] treewide: fix python packages broken from adding throws in python-aliases.nix
Date: Thu, 03 Apr 2025 15:24:44 +0000
Message-ID: <395785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395785
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes all packages broken by https://github.com/NixOS/nixpkgs/pull/394838

I used the following nix script to find packages that their evaluation were broken by the pr above

Code
```nix
let
  nixpkgsArgs = {
    config = {
      allowBroken = true;
      allowUnfree = true;
      allowUnsupportedSystem = true;
    };
    overlays = [];
    system = "x86_64-linux";
  };

  beforeNixpkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/5f0f90f2cad31897661caef263f98a30b1a1d1bc.tar.gz";
    sha256 = "0gxmr24i27izjzqx2iba9wz801dr7kpb0lq8xh0yj06fh8g4zhci";
  }) nixpkgsArgs;
  afterNixpkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/4c69dd5e83277af36bfbac8c21d1dd8196b87012.tar.gz";
    sha256 = "1mvxr04j5nhs56j2l3l5jh701ak1nidf4d0cxf01dfpyx5nd3slx";
  }) nixpkgsArgs;

  lib = beforeNixpkgs.lib;

  forEveryPackageCond = attrset: attrset.recurseForDerivations or false;
  forEveryPackageMapper = attrpath: _: let
    getPackage = packageSet: let
      package = lib.attrsets.getAttrFromPath attrpath packageSet;
    in
      if lib.isDerivation package then package.outPath
      else package;

    beforePackage = builtins.tryEval (getPackage beforeNixpkgs);
    afterPackage = builtins.tryEval (getPackage afterNixpkgs);
  in
    if !beforePackage.success && !afterPackage.success then "keep-fail"
    else if beforePackage.success && afterPackage.success then "keep-pass"
    else if beforePackage.success && !afterPackage.success then "regression"
    else if !beforePackage.success && afterPackage.success then "fix"
    else "unreachable";

  attrsetOfTests = lib.mapAttrsRecursiveCond forEveryPackageCond forEveryPackageMapper beforeNixpkgs;
  attrsetOfTests' = lib.filterAttrsRecursive (attrpath: value: let
      value' = builtins.tryEval value;
    in
      if !value'.success then false
      else if lib.isAttrs value'.value then true else {
      "keep-fail" = false;
      "keep-pass" = false;
      "regression" = true;
      "fix" = true;
      "unreachable" = true;
    }."${value}"
  ) attrsetOfTests;

  removeEmptyRecursively = lib.fixedPoints.converge (
    lib.attrsets.filterAttrsRecursive (n: v: v != { })
  );
in {
  result = removeEmptyRecursively attrsetOfTests';
  nonfiltered = attrsetOfTests;
  inherit beforeNixpkgs afterNixpkgs;
}
```
Result
```nix
{
  asitop = "regression";
  avell-unofficial-control-center = "regression";
  awsume = "regression";
  bitwarden-menu = "regression";
  buildbot = "regression";
  buildbot-full = "regression";
  buildbot-plugins = {
    badges = "regression";
    buildbot-pkg = "regression";
    console-view = "regression";
    grid-view = "regression";
    override = "regression";
    overrideDerivation = "regression";
    recurseForDerivations = "regression";
    waterfall-view = "regression";
    wsgi-dashboards = "regression";
    www = "regression";
  };
  buildbot-ui = "regression";
  buildbot-worker = "regression";
  buildbotPackages = {
    buildbot = "regression";
    buildbot-full = "regression";
    buildbot-pkg = "regression";
    buildbot-plugins = {
      badges = "regression";
      buildbot-pkg = "regression";
      console-view = "regression";
      grid-view = "regression";
      override = "regression";
      overrideDerivation = "regression";
      recurseForDerivations = "regression";
      waterfall-view = "regression";
      wsgi-dashboards = "regression";
      www = "regression";
    };
    buildbot-ui = "regression";
    buildbot-worker = "regression";
    python = "regression";
  };
  catcli = "regression";
  cloud-init = "regression";
  cxxtest = "regression";
  databricks-sql-cli = "regression";
  devpi-client = "regression";
  esphome = "regression";
  gitlint = "regression";
  gscrabble = "regression";
  gshogi = "regression";
  html5validator = "regression";
  mkosi = "regression";
  mkosi-full = "regression";
  mymcplus = "regression";
  netexec = "regression";
  nextinspace = "regression";
  nimbo = "regression";
  opentimestamps-client = "regression";
  persistent-evdev = "regression";
  pixel2svg = "regression";
  platformio = "regression";
  platformio-core = "regression";
  pysolfc = "regression";
  python312Packages = {
    conda = "regression";
    conda-libmamba-solver = "regression";
    fenics = "regression";
    libmambapy = "regression";
    libselinux = "regression";
    mkdocs-linkcheck = "regression";
    pythonPackages = "regression";
    semgrep = "regression";
    whispers = "regression";
  };
  python313Packages = {
    conda = "regression";
    conda-libmamba-solver = "regression";
    fenics = "regression";
    language-tool-python = "fix";
    libmambapy = "regression";
    libselinux = "regression";
    mkdocs-linkcheck = "regression";
    pythonPackages = "regression";
    semgrep = "regression";
    whispers = "regression";
  };
  remarkable-mouse = "regression";
  route-detect = "regression";
  semgrep = "regression";
  snagboot = "regression";
  sumorobot-manager = "regression";
  swaggerhole = "regression";
  tftui = "regression";
  thinkpad-scripts = "regression";
  twtxt = "regression";
  ubidump = "regression";
  vpn-slice = "regression";
  whispers = "regression";
  xflux-gui = "regression";
  zeroad = "regression";
  zeroad-unwrapped = "regression";
  zyn-fusion = "regression";
  zynaddsubfx = "regression";
  zynaddsubfx-fltk = "regression";
  zynaddsubfx-ntk = "regression";
}
```
supercedes https://github.com/NixOS/nixpkgs/pull/395731 https://github.com/NixOS/nixpkgs/pull/395733 https://github.com/NixOS/nixpkgs/pull/395844

partially supercedes https://github.com/NixOS/nixpkgs/pull/395723

fixes https://github.com/NixOS/nixpkgs/issues/395712

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395785
base-commit: 60b54c7aee3c0cefde72d1a151bb7d3a46361ca2
