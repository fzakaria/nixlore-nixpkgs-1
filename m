From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: buildComposerProject fails due to a missing plug-in
Date: Sat, 13 Jul 2024 14:32:22 +0000
Message-ID: <326835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326835
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I am trying to [migrate my local packages](https://github.com/jtojnar/nixfiles/pull/12) from composition-c4 to `buildComposerPackage` but package fails to build:
```
Running phase: unpackPhase
unpacking source archive /nix/store/s8g454a7mk5xyhmly27hp3jmc06v5zf7-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/s8g454a7mk5xyhmly27hp3jmc06v5zf7-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
calling 'preConfigure' function hook 'composerRepositoryConfigureHook'
Executing composerRepositoryConfigureHook
Finished composerRepositoryConfigureHook
calling 'preConfigure' function hook '_multioutConfig'
Running phase: buildPhase
calling 'preBuild' function hook 'composerRepositoryBuildHook'
Executing composerRepositoryBuildHook
Setting COMPOSER_ROOT_VERSION to 0-unstable-2022-05-28


  Command "build-local-repo-lock" is not defined.  

```
I based the code on the [example from the manual](https://nixos.org/manual/nixpkgs/unstable/#ssec-building-php-projects):
```nix
{ fetchFromGitHub,  php }:
php.buildComposerProject {
  pname = "flarum-webhooks-telegram-bridge";
  version = "unstable-2022-05-28";

  src = fetchFromGitHub {
    owner = "ogioncz";
    repo = "flarum-webhooks-telegram-bridge";
    rev = "ad47c3d19c69a1f2f8c6fb01f1d9d149aee74a5c";
    hash = "sha256-Wzf9sYujjksDwcQ1Ax/IBjw8wJeg0JBh5A1rCyvRIAs=";
  };

  vendorHash = "sha256-0zf9sYujjksDwcQ1Ax/IBjw8wJeg0JBh5A1rCyvRIAs=";
}
```
The example using the hooks in `mkDerivation` appears to be incomplete as well – it fails with:
```
       error: mkComposerRepository expects version argument.
```
## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

cc @drupol

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326835
