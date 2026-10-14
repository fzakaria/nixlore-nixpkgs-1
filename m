From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] treewide: install upstream AppStream metainfo (Rust packages)
Date: Wed, 14 Oct 2026 21:22:12 +0000
Message-ID: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014212212.U_imGL6PNarPeLDim9yr0kUOA0xYVKNpFmT0qRnlQ38@z>

Part of #574149.

These Rust packages install a desktop entry, but they do not install the AppStream metainfo file that upstream supplies in the source. This PR installs the upstream file to `share/metainfo`. Software centers and search sites use this file to show descriptions and screenshots.

There is one commit for each package. Most commits add one `install -Dm644` line to `postInstall`. Some commits do more:

- `oku` and `surfer`: also install the upstream desktop entry, and for `surfer`, the icon (Linux only).
- `zed-editor`: the upstream file is a template. The commit fills it with `envsubst`.
- `helix-unwrapped`, `evil-helix`, `devpod-desktop` and `rclone-ui`: the upstream file name does not contain the component ID, so the commit installs it as `<id>.metainfo.xml`.

I checked the packages' `share/metainfo` output contain the file.

## Desktop entry names

In these packages, `<launchable type="desktop-id">` in the metainfo file is not the name of the desktop entry that the package installs. Most of these are Flatpak files, or Tauri apps that name the desktop entry after `productName`. The metainfo is still useful without a match, for example for screenshots on search.nixos.org. I did not rename the desktop entries, because a rename can break user configuration such as `mimeapps.list`. Maintainers can decide this for each package.

| Package | `desktop-id` in metainfo | Installed desktop entry |
|---|---|---|
| `boilr` | `io.github.philipk.boilr.desktop` | `boilr.desktop` |
| `cc-switch` | `com.ccswitch.desktop.desktop` | `CC Switch.desktop` |
| `deadlock-mod-manager` | `dev.stormix.deadlock-mod-manager.desktop` | `Deadlock Mod Manager.desktop` |
| `emerald-legacy-launcher-unwrapped` | `io.github.Emerald_Legacy_Launcher.Emerald_Legacy_Launcher.desktop` | `LCE Emerald Launcher.desktop` |
| `fluux-messenger` | `net.processone.fluux.desktop` | `Fluux Messenger.desktop` |
| `frame-media-converter` | `io.github._66HEX.Frame.desktop` | `frame.desktop` |
| `gale` | `com.kesomannen.gale.desktop` | `Gale.desktop` |
| `gossip` | `com.mikedilger.gossip.desktop` | `Gossip.desktop` |
| `intiface-central` | `com.nonpolynomial.intiface_central.desktop` | `intiface-central.desktop` |
| `lapce` | `dev.lapce.lapce.desktop` | `lapce.desktop` |
| `lockbook-desktop` | `net.lockbook.Lockbook.desktop` | `lockbook-desktop.desktop` |
| `mediaharbor` | `org.mediaharbor.MediaHarbor.desktop` | `MediaHarbor.desktop` |
| `music-assistant-desktop` | `io.music_assistant.Companion.desktop` | `Music Assistant.desktop` |
| `noriskclient-launcher-unwrapped` | `gg.norisk.NoRiskClientLauncherV3.desktop` | `NoRisk Launcher.desktop` |
| `oculante` | `io.github.woelper.Oculante.desktop` | `oculante.desktop` |
| `overlayed` | `dev.overlayed.Overlayed.desktop` | `Overlayed.desktop` |
| `pandora-launcher-unwrapped` | `com.moulberry.PandoraLauncher.desktop` | `com.moulberry.pandoralauncher.desktop` |
| `rapidraw` | `io.github.CyberTimon.RapidRAW.desktop` | `RapidRAW.desktop` |
| `rclone-ui` | `com.rcloneui.RcloneUI.desktop` | `Rclone UI.desktop` |
| `rio` | `com.rioterm.Rio.desktop` | `rio.desktop` |
| `rustdesk-flutter` | `com.rustdesk.RustDesk.desktop` | `rustdesk.desktop`, `rustdesk-link.desktop` |
| `sone` | `io.github.lullabyX.sone.desktop` | `SONE.desktop` |
| `spotifast` | `rocks.spotifast.Spotifast.desktop` | `spotifast.desktop` |
| `tangara-companion` | `zone.cooltech.tangara.Companion.desktop` | `tangara-companion.desktop` |
| `zapfast` | `rocks.zapfast.ZapFast.desktop` | `zapfast.desktop` |
| `devpod-desktop` | `sh.loft.devpod.desktop` | `DevPod.desktop` |

`satty`: the metainfo file has no `<launchable>` element and no `<categories>`.

## Upstream validation problems

`appstreamcli validate --pedantic --no-net` reports these errors and warnings in the upstream files. I did not change the files:

- `gale`: `description-para-markup-invalid` (24 times)
- `neothesia`: `invalid-iso8601-date` (3 times)
- `oculante`: `tag-duplicated`
- `satty`: `app-categories-missing`
- `affine`, `gossip`, `rapidraw`, `deadlock-mod-manager`, `devpod-desktop`: warnings only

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
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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

Claude helped to write the code, the commit messages and this PR description.

Assisted-by: Claude:claude-opus-5-5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574150
base-commit: 5845f98838c97f955775009bea141c8e442b692c
