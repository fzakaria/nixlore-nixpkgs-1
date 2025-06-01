From: "DaniD3v" <DaniD3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] sddm.theme => sddm.themePackage
Date: Sun, 01 Jun 2025 10:45:29 +0000
Message-ID: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR introduces a `sddm.themePackage` option to simplify SDDM theme installation.

Fixes #354834

## Problems with `sddm.theme`:
To install an sddm theme a user previously had to go through these steps:

- Find out the theme `Name` by manually inspecting `metadata.desktop` or reading the package homepage for [services.displayManager.sddm.theme](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=sddm+theme)
- Install the theme package to [environment.systemPackages](https://search.nixos.org/options?channel=25.05&from=0&size=50&sort=relevance&type=packages&query=environment+systemPackages), so that SDDM finds it in `share/sddm/themes`
- Add the theme package to [services.displayManager.sddm.extraPackages](https://search.nixos.org/options?query=extraPackages%20sddm&channel=25.05), so that SDDM is able to access its Qt dependencies
  - Alternatively the package has to use `$out/nix-support/propagated-user-env-packages`, which (as I understand it) bloats the global environment

To customize the theme one has to go through another lengthy (and undocumented) procedure.

- Inspect the theme nix source to find out if it has overrides that allow customization. Now there are a few options
  - The theme doesn't expose any overrides - You're screwed and can't customize the theme unless you patch `nixpkgs`
  - The theme only exposes some overrides such as `Background` - You can partially customize the theme
  - The theme exposes a override with a non-standardized name (`themeConfig`) that lets you properly customize the theme

  In any way a manual inspection of the nix package source is necessary

- To select a different theme flavor the process is similar. You have to check for overrides in the nix package.
  The options have inconsistent names such as `embededTheme` or `flavor` or are not exposed at all (you can't select a flavor)
  Across all themes there is never any integrity checking whether a flavor is valid.

## How this PR addresses those Problems
This PR tries to solve this by introducing the `sddm.themePackage` option which automatically does all of those steps for you.
A new `buildSddmThemePackage` builder is added that simplifies maintaining and adding new SDDM themes.

The `propagatedBuildInputs` are renamed to `sddmBuildInputs` and used in [services.displayManager.sddm.extraPackages](https://search.nixos.org/options?query=extraPackages%20sddm&channel=25.05) directly.
The path to the config file has to be specified in the builder, meaning that it can be overwritten automatically for every package. The builder exposes a passthru that allows editing the theme.
The old overrides (`themeConfig`, `background`, ...) still work but print a deprecation warning.

## Other advantages of this approach
A `buildSddmThemePackage` builder makes SDDM themes more standardized and new documentation will make it way easier to package new SDDM themes.

The builder exposes a `testGreeter` that makes testing themes way easier.

## Packaging a theme
See the [`buildSddmThemePackage` docs](https://github.com/DaniD3v/nixpkgs/blob/sddm-themePackage/doc/packages/sddm.section.md).

## Open Questions
- Should we parse `meta.license` from `metadata.desktop` automatically?
- Should there be a `sddmThemes` package set at the cost of not using `by-name`?
- Should the remaining Qt 6 themes be ported here or by their maintainers in follow-ups? @romildo (`qogir-kde`, `utterly-nord-plasma`, `whitesur-kde`), @khaneliman (`catppuccin-sddm-corners`)
- Should the src stay a separate derivation?
I think its cleaner but maybe 2 derivations are bad?

## Discussion
- `buildSddmThemePackage` sets `dontConfigure`/`dontBuild`, so themes that need a build step (`catppuccin-sddm`) use a nested `src` derivation. This makes them harder to override.
- `kdePackages.sddm-theme-breeze` needs `plasma-workspace` in `sddmBuildInputs`, which grows the greeter closure from 697 MiB to 2.8 GiB. A separate output for its QML modules would fix this, but that's up to the KDE team.
- The code blocks in the docs aren't tested. `nixosTests.sddm` could use `elegant-sddm.withConfig { ... }` to cover them.

## PR Status

### Core functionality
- [x] basic `sddmBuildThemePackage`
- [x] `testGreeter` `passthru` of `sddmBuildThemePackage`
- [x] `withConfig` `passthru`
- [x] `themePackage` module
- [x] add sanity checks to find `metadata.desktop` and `theme.conf`
- [x] remove `sddm.theme`

### Porting packages
Qt 6:
- [x] `catppuccin-sddm`
- [x] `elegant-sddm`
- [x] `sddm-astronaut`
- [x] `where-is-my-sddm-theme` (Qt 5 variant dropped)
- [x] `kdePackages.sddm-theme-breeze`
- [x] `sddm.themes.{elarun,maldives,maui,maya}`
- [ ] `catppuccin-sddm-corners`
- [ ] `qogir-kde`
- [ ] `utterly-nord-plasma`
- [ ] `whitesur-kde`

Many of the unpackaged themes have an annoying `install.sh` script that needs to be patched because it copies to `/usr/share` and requires root.

### Testing
- [x] Run the `testGreeter` with all SDDM themes.

AI disclosure: in the commits with an `Assisted-by:` trailer, individual hunks were proposed by AI, then manually edited and approved.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412905
base-commit: 4a616a343aea95d18a93d65d5270836e10839078
