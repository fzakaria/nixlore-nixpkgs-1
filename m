From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Thu, 30 Nov 2023 00:36:08 +0000
Message-ID: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Prior to this PR:
```nix
nix-repl> mendeley.name
"mendeley-2.105.0"

nix-repl> mendeley.pname
"mendeley-2.105.0"
```
With this PR:
```nix
nix-repl> mendeley.name
"mendeley-2.105.0"

nix-repl> mendeley.pname
"mendeley"
```
The erroneous `pname`s has been the source of many issues, especially since the wrapped software tends to be unfree. `nixpkgs.config.allowUnfreePredicate`, even when using `lib.getName` would need to include the version number. Fixes like [this](https://github.com/NixOS/nixpkgs/compare/9cf0738eaf72b9f0c02e0e78d9443a1e2d7fa3e1..7bd1880b94bd721df440cd9c3c1dcc34181f40ac) will become a thing of the past.

An other common fix we don't need to apply any more is `mv $out/bin/$pname $out/bin/${pname}` to strip the version from the resulting binary in `bin/`. Here is a listing of the likely affected files which this PR will fix before dropping the `WIP:` prefix:

`rg wrapType -l | xargs grep mv`
```
pkgs/applications/video/molotov/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/video/losslesscut-bin/build-from-appimage.nix:    mv $out/bin/{${pname}-${version},losslesscut}
pkgs/applications/graphics/upscayl/default.nix:      mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/video/electronplayer/electronplayer.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/graphics/pureref/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/editors/codux/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/networking/cozy-drive/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/networking/instant-messengers/keet/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/networking/instant-messengers/session-desktop/default.nix:    mv bin/session-desktop-${version} bin/session-desktop
pkgs/applications/networking/instant-messengers/beeper/default.nix:    mv bin/${name} bin/${pname}
pkgs/applications/networking/instant-messengers/zulip/default.nix:    mv "$out/bin/${pname}-${version}" "$out/bin/${pname}"
pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix:    mv $out/bin/{${pname}-${version},caprine}
pkgs/applications/networking/mailreaders/electron-mail/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/networking/cluster/openlens/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/networking/cluster/lens/linux.nix:      mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/networking/feedreaders/fluent-reader/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/networking/station/default.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/networking/Sylk/default.nix:  extraInstallCommands = "mv $out/bin/{${name},${pname}}";
pkgs/applications/networking/newsreaders/raven-reader/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/networking/irc/irccloud/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/audio/sonixd/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/audio/cider/default.nix:      mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/audio/museeks/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/audio/ytmdesktop/default.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/misc/neo4j-desktop/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/misc/marktext/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/misc/fspy/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/misc/notable/default.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/misc/devdocs-desktop/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/misc/joplin-desktop/default.nix:      mv $out/bin/{${pname}-${version},${pname}}
pkgs/applications/misc/zettlr/generic.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/misc/chrysalis/default.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/misc/lunatask/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/misc/protonup-qt/default.nix:    mv $out/bin/{${pname}-${version},${pname}}
pkgs/applications/misc/notesnook/default.nix:      mv $out/bin/{${pname}-${version},${pname}}
pkgs/applications/misc/mobilecoin-wallet/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/misc/firefly-desktop/default.nix:    mv $out/bin/${pname}-${version} $out/bin/firefly-desktop
pkgs/applications/misc/golden-cheetah-bin/default.nix:    mv $out/bin/${pname}-${version} $out/bin/GoldenCheetah
pkgs/applications/misc/anytype/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/office/timeular/default.nix:    mv $out/bin/{${pname}-${version},${pname}}
pkgs/applications/version-management/radicle-upstream/default.nix:      mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/science/biology/jbrowse/default.nix:    mv $out/bin/jbrowse-${version} $out/bin/jbrowse-desktop
pkgs/applications/office/notion-app-enhanced/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/office/p3x-onenote/default.nix:    armv7l-linux = "-armv7l";
pkgs/applications/office/p3x-onenote/default.nix:    armv7l-linux = "1pvr8f1ccl4nyfmshn3v3jfaa5x519rsy57g4pdapffj10vpbkb8";
pkgs/applications/office/p3x-onenote/default.nix:    mv $out/bin/${name} $out/bin/p3x-onenote
pkgs/applications/office/p3x-onenote/default.nix:    platforms = [ "x86_64-linux" "aarch64-linux" "armv7l-linux" ];
pkgs/applications/office/mendeley/default.nix:    mv $out/bin/$pname $out/bin/${executableName}
pkgs/applications/office/tusk/default.nix:    mv $out/bin/{${pname}-${version},${pname}}
pkgs/applications/blockchains/crypto-org-wallet/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/blockchains/trezor-suite/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/applications/blockchains/mycrypto/default.nix:    mv $out/bin/{${name},${pname}}
pkgs/applications/blockchains/mycrypto/default.nix:    mv $out/share/icons/hicolor/{0x0,256x256}
pkgs/applications/blockchains/ledger-live-desktop/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/applications/blockchains/zecwallet-lite/default.nix:      mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/development/web/bootstrap-studio/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/development/tools/altair-graphql-client/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/tools/networking/mockoon/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/tools/networking/motrix/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/tools/networking/requestly/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/tools/misc/via/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/tools/misc/wootility/default.nix:  extraInstallCommands = "mv $out/bin/{${pname}-${version},${pname}}";
pkgs/tools/misc/vial/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/tools/misc/mathpix-snipping-tool/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/tools/misc/betterdiscord-installer/default.nix:    sha256 = "103acb11qmvjmf6g9lgsfm5jyahfwfdqw0x9w6lmv1hzwbs26dsr";
pkgs/tools/misc/betterdiscord-installer/default.nix:    mv $out/bin/${name} $out/bin/${pname}
pkgs/tools/security/buttercup-desktop/default.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/by-name/hi/hifile/package.nix:    mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/by-name/si/simplex-chat-desktop/package.nix:      mv $out/bin/${pname}-${version} $out/bin/${pname}
pkgs/by-name/be/beekeeper-studio/package.nix:    mv $out/bin/{${pname}-${version},${pname}}
pkgs/by-name/im/immersed-vr/package.nix:    mv $out/bin/{${name},${pname}}
pkgs/by-name/lu/lunar-client/package.nix:    mv $out/bin/{${pname}-${version},${pname}}
pkgs/games/osu-lazer/bin.nix:      mv -v $out/bin/${pname}-${version} $out/bin/osu\!
```
I'll run a nixpkgs-review over night

closes #262506 (parallel effort)
closes #262350
~~fixes `#267508`~~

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271071
base-commit: 43129fa7763313ada48a0a12fd951f3f49a03d3e
