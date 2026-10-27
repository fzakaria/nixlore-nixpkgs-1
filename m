From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/42] treewide: install upstream AppStream metainfo (CMake packages)
Date: Tue, 27 Oct 2026 09:19:22 +0000
Message-ID: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091922.wjdGzpeOSkbIHdAh6w94ShkDRP_slyAEU6cFzxwEAJc@z>

Part of #574149.

These CMake packages install a desktop entry, but they do not install the AppStream metainfo file that upstream supplies in the source. This PR installs the upstream file to `share/metainfo`. Software centers and search sites use this file to show descriptions and screenshots.

There is one commit for each package. Most commits add one `install -Dm644` line to `postInstall` or to the custom `installPhase`. Some commits do more:

- `inochi2d`: the change is in the shared `generic.nix`, so it applies to `inochi-session` and `inochi-creator`. I built only `inochi-session`, because the `buildPhase` of `inochi-creator` fails on master.
- `chatterino2`: the change is in the shared `common.nix`, so it applies to `chatterino7` too.
- `anilibria-winmaclinux`, `chatterino2`, `furnace`, `notepad-next` and `tic-80`: `postInstall` had only a Darwin part. The commit adds a Linux part, and nixfmt indents the Darwin part again.
- `tev`: sets the upstream CMake option `-DTEV_CREATE_METAINFO=1`.
- `gittyup`: sets the upstream CMake option `GENERATE_APPDATA`.
- `far2l`: CMake generates the file with Python `markdown`, so the commit adds it to `nativeBuildInputs`.
- `furnace`: upstream CMake generates the file only from a git checkout, because it adds the releases from the git tags. The commit installs the template without releases.
- `dolphin-emu`: installs the file that CMake generates in the build directory, as the upstream Flatpak manifest does. The commit removes the generated release, because its date comes from `SOURCE_DATE_EPOCH` (`1980-01-01`).
- `pcsx2`: the upstream file is a template. The commit removes the release line, because its date comes from git, and sets the commit hash to the source tag.
- `monero-gui`: the commit removes the template release line, because it is not valid XML.
- `odamex`: also installs the releases file to `share/metainfo/releases`.
- `jazz2`, `media-downloader` and `nvidia-system-monitor-qt`: upstream CMake installs the file only in Flatpak builds. These builds also change the behavior of the program, so the commit installs the file manually.
- `beamerpresenter` and `eiskaltdcpp`: the upstream CMake option `INSTALL_METAINFO` installs a wrong file name or a second file with the same ID, so the commit installs the file manually.
- `eiskaltdcpp`, `furnace`, `gittyup`, `jazz2`, `js8call`, `neovim-unwrapped`, `rclone-browser` and `satdump`: the upstream file name does not contain the component ID, so the commit installs it as `<id>.metainfo.xml`.

I built each package and checked that its `share/metainfo` output contains the file.

## Desktop entry names

In these packages, `<launchable type="desktop-id">` in the metainfo file is not the name of the desktop entry that the package installs. Most of these are Flatpak files. The metainfo is still useful without a match, for example for screenshots on search.nixos.org. I did not rename the desktop entries, because a rename can break user configuration such as `mimeapps.list`. Maintainers can decide this for each package.

| Package | `desktop-id` in metainfo | Installed desktop entry |
|---|---|---|
| `abaddon` | `io.github.uowuo.abaddon.desktop` | `abaddon.desktop` |
| `anilibria-winmaclinux` | `tv.anilibria.anilibria.desktop` | `AniLiberty.desktop`, `tv.aniliberty.AniLiberty.desktop` |
| `beamerpresenter` | `io.github.stiglers-eponym.BeamerPresenter.desktop` | `beamerpresenter.desktop` |
| `cro-mag-rally` | `io.jor.cromagrally.desktop` | `cromagrally.desktop` |
| `dhewm3` | `org.dhewm3.Dhewm3.desktop` | `dhewm3.desktop` |
| `feather` | `org.featherwallet.Feather.desktop` | `feather.desktop` |
| `gittyup` | `com.github.Murmele.Gittyup.desktop` | `gittyup.desktop` |
| `ioquake3` | `ioquake3.desktop` | `IOQuake3.desktop` |
| `jazz2` | `dev.de4th.jazz2.desktop` | `jazz2.desktop` |
| `media-downloader` | `io.github.mhogomchungu.media-downloader.desktop` | `media-downloader.desktop` |
| `monero-gui` | `org.getmonero.Monero.desktop` | `monero-wallet-gui.desktop` |
| `nanosaur` | `io.jor.nanosaur.desktop` | `nanosaur.desktop` |
| `nanosaur2` | `io.jor.nanosaur2.desktop` | `nanosaur2.desktop` |
| `notepad-next` | `com.github.dail8859.NotepadNext.desktop` | `NotepadNext.desktop` |
| `nvidia-system-monitor-qt` | `io.github.congard.qnvsm.desktop` | `nvidia-system-monitor-qt.desktop` |
| `odamex` | `net.odamex.Odamex.Client.desktop` | `odamex.desktop`, `odalaunch.desktop`, `odasrv.desktop` |
| `pcsx2` | `net.pcsx2.PCSX2.desktop` | `PCSX2.desktop` |
| `pokefinder` | `io.github.admiral_fish.pokefinder.desktop` | `pokefinder.desktop` |
| `serious-sam-classic` | `io.itch.tx00100xt.serioussam.desktop`, `io.itch.tx00100xt.serioussamse.desktop` | `serioussam.desktop`, `serioussamse.desktop` |
| `supercell-wx` | `net.supercellwx.app.desktop` | `supercell-wx.desktop` |
| `tic-80` | `com.tic80.TIC_80.desktop` | `tic80.desktop` |
| `vnote` | `fun.vnote.app.VNote.desktop` | `vnote.desktop` |

`mcontrolcenter` and `rclone-browser`: the metainfo file has no `<launchable>` element.

## Upstream validation problems

`appstreamcli validate --no-net` reports these errors and warnings in the upstream files. I did not change the files, except for the release lines above:

- `anilibria-winmaclinux`: `metainfo-localized-description-tag`
- `beamerpresenter`: `description-para-markup-invalid`
- `dolphin-emu`: `cid-domain-not-lowercase`
- `m8c`: `web-url-expected`
- `mcontrolcenter` and `rclone-browser`: `desktop-app-launchable-missing`
- `satdump`: `metadata-license-invalid`
- `odamex`: an invalid date in the releases file (warning)
- `openomf`: `developer-id-invalid` (warning)

## Packages not in this PR

- `edb`, `qelectrotech` and `teeworlds`: the upstream file uses the old AppData format (`<application>` root), and `appstreamcli` rejects it with `metainfo-ancient`.
- `dolphin-emu-primehack`: the source contains the unchanged Dolphin metainfo, which describes a different app.
- `transmission_4-qt`: upstream has metainfo only for the GTK app.

Claude helped to write the code, the commit messages and this PR description.

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_01WFpeeELp9GCE8fYP3eLQEQ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579597
base-commit: cbd8baf14435e788b7a4f427132b9f90b8ede8d4
