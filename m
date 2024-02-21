From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] Add meta.pkgConfigModules to gtk4 and dependencies
Date: Wed, 21 Feb 2024 15:19:55 +0000
Message-ID: <290448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290448
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is PR #285125 from @eldritch-cookie, with review comments fixed, and rebased.

## Things done

Built on platform: `x86_64-linux`

I used the following file to test the changes:
```nix
{ pkgs ? import ./default.nix { } }:

with pkgs;

let
  changed = [
    appstream
    expat
    fontconfig
    fribidi
    graphene
    gtk4
    isocodes
    libadwaita
    libdeflate
    libepoxy
    libffi
    libtiff
    libxkbcommon
    libxml2
    pango
    pixman
    graphite2
    tracker
    vulkan-loader
    wayland
    xz
  ];

  relevant = [
    libxml2Python
  ];

in
{
  together = linkFarmFromDrvs "eval-meta-pkgConfigModules" (changed ++ relevant);

  newChecks = linkFarmFromDrvs "test-pkgConfigModules"
    (lib.concatMap (drv: map (output: output.tests.pkg-config) drv.all) changed);

  metas = let
    dumpJSON = xs: "[\n${lib.concatMapStringsSep ",\n" builtins.toJSON xs}\n]\n";
    getMeta = drv: builtins.removeAttrs drv.meta [ "pkgConfigModules" "position" ];
  in
    runCommandLocal "metas.json" {
    nativeBuildInputs = [ jq ];
    metas = dumpJSON (map getMeta changed);
  } ''
    jq . <<< "$metas" > $out
  '';
}
```
To ensure that only package `meta` has changed, not the derivations, I compare store paths before and after applying these changes:
```
$ nix path-info -f ./test-meta-pkgConfigModules.nix together
/nix/store/q072z4gx5wa16lw15rjh7r4cy867vki7-eval-meta-pkgConfigModules
```
And to run `testers.hasPkgConfigModules` for each modified package:
```
$ nix build -L -f test-meta-pkgConfigModules.nix newChecks
```
Checking that `meta` has not changed for any package (besides `meta.pkgConfigModules`), I run this before and after applying these changes, and check that the resulting file is exactly the same:
```
$ nix build -L -f test-meta-pkgConfigModules.nix metas -o metas-after
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/290448
base-commit: f433c05d56393df721d791029402f676d262c399
