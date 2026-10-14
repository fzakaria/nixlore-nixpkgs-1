From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: install upstream AppStream metainfo in packages with a desktop entry
Date: Wed, 14 Oct 2026 21:21:35 +0000
Message-ID: <574149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574149
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014212135.PCGTOGUdUn0z-RXq0OahyP1UBVoaZt3XfQnM1XB9YW0@z>

Many packages install a desktop entry, but do not install the AppStream metainfo file that upstream supplies in its source. Software centers (GNOME Software, KDE Discover) and search sites use this file to show descriptions, screenshots and release notes. For example, the AppStream support in nixos-search reads screenshots from `share/metainfo` in package outputs.

Usually, the fix is one line in `postInstall`:
```nix
install -Dm644 path/to/<id>.metainfo.xml -t $out/share/metainfo
```
## How this list was made

- The nix-index database of 2026-10-11 (nixos-unstable) gives 3340 packages with a file in `share/applications`. Of these, 1886 have no file in `share/metainfo` or `share/appdata` in any output.
- For the 1137 of these packages with a source from GitHub, the repository tree at the packaged revision was searched for `*.metainfo.xml` and `*.appdata.xml` (and `.in` templates).
- 222 packages have such a file upstream. The list shows one file for each package.

Limits:

- Sources that are not on GitHub (GitLab, Codeberg, tarballs) are not in the list yet.
- Packages that install no desktop entry are not in the list. Some of them also need a desktop entry.
- Some files are for Flatpak builds. Their `<launchable type="desktop-id">` can be different from the name of the desktop entry that the package installs.
- A file in the tree can be for a different program in the same repository. Examine each file before you install it.

## Packages

### cmake (52)

- [ ] `_86box`: `src/unix/assets/net.86box.86Box.metainfo.xml`
- [ ] `abaddon`: `res/desktop/io.github.uowuo.abaddon.metainfo.xml`
- [ ] `anilibria-winmaclinux`: `tv.anilibria.anilibria.appdata.xml`
- [ ] `beamerpresenter`: `packaging/io.github.stiglers_eponym.BeamerPresenter.metainfo.xml`
- [ ] `beamerpresenter-poppler`: `packaging/io.github.stiglers_eponym.BeamerPresenter.metainfo.xml`
- [ ] `bugdom`: `packaging/io.jor.bugdom.appdata.xml`
- [ ] `chatterino2`: `resources/com.chatterino.chatterino.appdata.xml`
- [ ] `chatterino7`: `resources/com.chatterino.chatterino.appdata.xml`
- [ ] `cro-mag-rally`: `packaging/io.jor.cromagrally.appdata.xml`
- [ ] `dhewm3`: `dist/linux/share/metainfo/org.dhewm3.Dhewm3.metainfo.xml`
- [ ] `dolphin-emu`: `Flatpak/org.DolphinEmu.dolphin-emu.metainfo.xml.in`
- [ ] `dolphin-emu-primehack`: `Flatpak/org.DolphinEmu.dolphin-emu.metainfo.xml.in`
- [ ] `dusklight`: `platforms/freedesktop/dev.twilitrealm.dusk.metainfo.xml`
- [ ] `edb`: `edb.appdata.xml`
- [ ] `eiskaltdcpp`: `eiskaltdcpp-daemon/eiskaltdcpp-daemon.appdata.xml`
- [ ] `far2l`: `far2l/DE/io.github.elfmz.far2l.metainfo.xml.in`
- [ ] `feather`: `contrib/flatpak/share/metainfo/org.featherwallet.Feather.metainfo.xml`
- [ ] `furnace`: `res/furnace.appdata.xml.in`
- [ ] `gittyup`: `rsrc/linux/com.github.Murmele.Gittyup.appdata.xml.in`
- [ ] `inochi-session`: `build-aux/linux/inochi-session.appdata.xml`
- [ ] `ioquake3`: `misc/linux/org.ioquake3.ioquake3.metainfo.xml`
- [ ] `jazz2`: `Sources/project.metainfo.xml`
- [ ] `js8call`: `.github/workflows/misc/JS8Call.appdata.xml`
- [ ] `librum`: `com.librumreader.librum.metainfo.xml`
- [ ] `m8c`: `package/appimage/m8c.appdata.xml`
- [ ] `mcontrolcenter`: `resources/mcontrolcenter.appdata.xml`
- [ ] `media-downloader`: `src/flatpak/io.github.mhogomchungu.media-downloader.metainfo.xml`
- [ ] `monero-gui`: `share/org.getmonero.Monero.metainfo.xml`
- [ ] `nanosaur`: `packaging/io.jor.nanosaur.appdata.xml`
- [ ] `nanosaur2`: `packaging/io.jor.nanosaur2.appdata.xml`
- [ ] `neovim-unwrapped`: `runtime/nvim.appdata.xml`
- [ ] `notepad-next`: `deploy/linux/com.github.dail8859.NotepadNext.metainfo.xml`
- [ ] `nvidia-system-monitor-qt`: `package/flatpak/io.github.congard.qnvsm.metainfo.xml`
- [ ] `odamex`: `packaging/linux/net.odamex.Odamex.metainfo.xml`
- [ ] `openomf`: `resources/flatpak/org.openomf.OpenOMF.metainfo.xml`
- [ ] `orca-slicer`: `scripts/flatpak/com.orcaslicer.OrcaSlicer.metainfo.xml`
- [ ] `otto-matic`: `packaging/io.jor.ottomatic.appdata.xml`
- [ ] `pcsx2`: `.github/workflows/scripts/linux/pcsx2-qt.metainfo.xml.in`
- [ ] `pokefinder`: `Form/io.github.admiral_fish.pokefinder.appdata.xml`
- [ ] `qelectrotech`: `misc/qelectrotech.appdata.xml`
- [ ] `quassel`: `data/quassel.appdata.xml`
- [ ] `quasselClient`: `data/quassel.appdata.xml`
- [ ] `rclone-browser`: `assets/rclone-browser.appdata.xml`
- [ ] `satdump`: `satdump.appdata.xml`
- [ ] `serious-sam-classic`: `appimage/serioussam/io.itch.tx00100xt.serioussam.appdata.xml`
- [ ] `serious-sam-classic-vulkan`: `appimage/serioussam/io.itch.tx00100xt.serioussam-vk.appdata.xml`
- [ ] `supercell-wx`: `scwx-qt/res/linux/net.supercellwx.app.metainfo.xml.in`
- [ ] `teeworlds`: `other/teeworlds.appdata.xml`
- [ ] `tev`: `resources/linux/tev.metainfo.xml.in`
- [ ] `tic-80`: `build/linux/com.tic80.TIC_80.metainfo.xml`
- [ ] `transmission_4-qt`: `gtk/transmission-gtk.metainfo.xml.in`
- [ ] `vnote`: `src/data/core/fun.vnote.app.VNote.metainfo.xml`

### rust (41)

PR: #574150

- [x] `affine`: `packages/frontend/apps/electron/resources/affine.metainfo.xml`
- [x] `amdgpu_top`: `assets/io.github.umio_yasuno.amdgpu_top.metainfo.xml`
- [x] `balatro-mod-manager`: `packaging/flatpak/io.balatro.ModManager.metainfo.xml`
- [x] `boilr`: `flatpak/io.github.philipk.boilr.appdata.xml`
- [x] `boxbuddy`: `io.github.dvlv.boxbuddyrs.metainfo.xml`
- [x] `cc-switch`: `flatpak/com.ccswitch.desktop.metainfo.xml`
- [x] `cosmic-ext-applet-sysinfo`: `data/io.github.cosmic_utils.sysinfo-applet.metainfo.xml`
- [x] `cosmic-ext-applet-weather`: `data/io.github.cosmic_utils.weather-applet.metainfo.xml`
- [x] `deadlock-mod-manager`: `apps/desktop/src-tauri/dev.stormix.deadlock-mod-manager.metainfo.xml`
- [x] `devpod-desktop`: `desktop/flatpak/DevPod.metainfo.xml`
- [x] `emerald-legacy-launcher-unwrapped`: `flatpak/io.github.Emerald_Legacy_Launcher.Emerald_Legacy_Launcher.metainfo.xml`
- [x] `evil-helix`: `contrib/Helix.appdata.xml`
- [x] `fluux-messenger`: `packaging/flatpak/com.processone.fluux.metainfo.xml`
- [x] `frame-media-converter`: `packaging/flathub/io.github._66HEX.Frame.metainfo.xml`
- [x] `gale`: `flatpak/com.kesomannen.gale.metainfo.xml`
- [x] `gossip`: `packaging/flatpak/com.mikedilger.gossip.metainfo.xml`
- [x] `halloy`: `assets/linux/org.squidowl.halloy.appdata.xml`
- [x] `helix-unwrapped`: `contrib/Helix.appdata.xml`
- [x] `intiface-central`: `linux/com.nonpolynomial.intiface_central.metainfo.xml`
- [x] `ivyterm`: `data/com.tomiyou.ivyTerm.metainfo.xml`
- [x] `lact`: `res/io.github.ilya_zlobintsev.LACT.metainfo.xml`
- [x] `lapce`: `extra/linux/dev.lapce.lapce.metainfo.xml`
- [x] `lockbook-desktop`: `utils/dev/flatpak-package/net.lockbook.Lockbook.appdata.xml`
- [x] `mediaharbor`: `packaging/flatpak/org.mediaharbor.MediaHarbor.metainfo.xml`
- [x] `music-assistant-desktop`: `packaging/flatpak/io.music_assistant.Companion.metainfo.xml`
- [x] `neothesia`: `flatpak/com.github.polymeilex.neothesia.metainfo.xml`
- [x] `noriskclient-launcher-unwrapped`: `packaging/gg.norisk.NoRiskClientLauncherV3.metainfo.xml`
- [x] `oculante`: `res/flathub/io.github.woelper.Oculante.metainfo.xml`
- [x] `overlayed`: `distribution/dev.overlayed.Overlayed.metainfo.xml`
- [x] `pandora-launcher-unwrapped`: `package/flatpak/com.moulberry.PandoraLauncher.metainfo.xml`
- [x] `rapidraw`: `data/io.github.CyberTimon.RapidRAW.metainfo.xml`
- [x] `rclone-ui`: `src-tauri/flatpak.metainfo.xml`
- [x] `rio`: `misc/com.rioterm.Rio.metainfo.xml`
- [x] `rustdesk-flutter`: `flatpak/com.rustdesk.RustDesk.metainfo.xml`
- [x] `satty`: `org.satty.Satty.metainfo.xml`
- [x] `sone`: `data/io.github.lullabyX.sone.metainfo.xml`
- [x] `spotifast`: `packaging/flatpak/rocks.spotifast.Spotifast.metainfo.xml`
- [x] `system76-keyboard-configurator`: `linux/com.system76.keyboardconfigurator.appdata.xml`
- [x] `tangara-companion`: `data/zone.cooltech.tangara.Companion.metainfo.xml`
- [x] `zapfast`: `packaging/flatpak/rocks.zapfast.ZapFast.metainfo.xml`
- [x] `zed-editor`: `crates/zed/resources/flatpak/zed.metainfo.xml.in`

### other (29)

- [ ] `adoptopenjdk-icedtea-web`: `metadata.in/icedtea-web-javaws.appdata.xml`
- [ ] `brogue-ce`: `linux/io.github.tmewett.brogue.metainfo.xml`
- [ ] `clamtk`: `com.github.davetheunsub.clamtk.appdata.xml`
- [ ] `classicube`: `misc/flatpak/net.classicube.flatpak.client.metainfo.xml`
- [ ] `collision`: `data/dev.geopjr.Collision.metainfo.xml.in`
- [ ] `dayon`: `appimage/dayon.appDir/usr/share/metainfo/dayon.appdata.xml`
- [ ] `dsda-launcher`: `dist/linux/eu.pedro_beirao.dsda-launcher.metainfo.xml`
- [ ] `fheroes2`: `script/packaging/common/fheroes2.metainfo.xml`
- [ ] `godot`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godot3`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godotPackages_4_3.godot`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godotPackages_4_4.godot`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godotPackages_4_5.godot`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godotPackages_4_6.godot`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `godsvg`: `no_export/distribution/com.godsvg.GodSVG.metainfo.xml`
- [ ] `goofcord`: `assetsDev/io.github.milkshiift.GoofCord.metainfo.xml`
- [ ] `gpscorrelate`: `io.github.dfandrich.gpscorrelate.metainfo.xml.in`
- [ ] `helio-workstation`: `Projects/Deployment/Linux/fm.helio.Workstation.metainfo.xml`
- [ ] `lazpaint`: `Install/flatpak/io.github.bgrabitmap.LazPaint.metainfo.xml`
- [ ] `leo-editor`: `packaging/linux/leo.metainfo.xml`
- [ ] `lorien`: `public/linux/com.github.mbrlabs.Lorien.metainfo.xml`
- [ ] `meshtasticd`: `bin/org.meshtastic.meshtasticd.metainfo.xml`
- [ ] `pixelorama`: `Misc/Linux/com.orama_interactive.Pixelorama.appdata.xml`
- [ ] `rtfm`: `data/io.github.hugopl.rtfm.metainfo.xml`
- [ ] `seq66`: `data/share/metainfo/seq66.appdata.xml`
- [ ] `sgdboop`: `com.steamgriddb.SGDBoop.appdata.xml`
- [ ] `ultimate-doom-builder`: `flatpak/io.github.ultimatedoombuilder.ultimatedoombuilder.metainfo.xml`
- [ ] `ultrastardx`: `dists/ultrastardx.appdata.xml`
- [ ] `wifi-qr`: `wifi-qr.metainfo.xml`

### python (25)

- [ ] `ausweiskopie`: `contrib/in.varb.Ausweiskopie.metainfo.xml`
- [ ] `boxflat`: `io.github.lawstorant.boxflat.metainfo.xml`
- [ ] `densify`: `AppImage/src/io.3df.osi.densify.metainfo.xml`
- [ ] `git-cola`: `share/metainfo/git-cola.appdata.xml`
- [ ] `gitfourchette`: `pkg/flatpak/org.gitfourchette.gitfourchette.metainfo.xml`
- [ ] `gns3-gui`: `gns3-gui.appdata.xml`
- [ ] `gtimelog`: `gtimelog.appdata.xml`
- [ ] `hushboard`: `hushboard.metainfo.xml`
- [ ] `input-remapper`: `data/io.github.sezanzeb.input_remapper.metainfo.xml`
- [ ] `nagstamon`: `Nagstamon/resources/nagstamon.appdata.xml`
- [ ] `nitrokey-app2`: `meta/com.nitrokey.nitrokey-app2.metainfo.xml`
- [ ] `normcap`: `bundle/flatpak/com.github.dynobo.normcap.appdata.xml`
- [ ] `novelwriter`: `setup/novelwriter.appdata.xml`
- [ ] `openfreebuds`: `openfreebuds_qt/assets/pw.mmk.OpenFreebuds.metainfo.xml`
- [ ] `pick-colour-picker`: `pick-colour-picker.appdata.xml`
- [ ] `protontricks`: `data/com.github.Matoking.protontricks.metainfo.xml`
- [ ] `pytrainer`: `pytrainer.appdata.xml`
- [ ] `scantpaper`: `scantpaper.appdata.xml` (#588469)
- [ ] `sc-controller`: `scripts/io.github.c0rn3j.sc-controller.metainfo.xml`
- [ ] `skytemple`: `org.skytemple.SkyTemple.appdata.xml`
- [x] `tauon`: `extra/com.github.taiko2k.tauonmb.metainfo.xml`
- [ ] `thonny`: `packaging/linux/org.thonny.Thonny.appdata.xml`
- [ ] `vimiv-qt`: `misc/org.karlch.vimiv.qt.metainfo.xml`
- [ ] `vorta`: `src/vorta/assets/metadata/com.borgbase.Vorta.appdata.xml`
- [ ] `zapzap`: `share/metainfo/com.rtosta.zapzap.appdata.xml`

### qmake (20)

- [ ] `cool-retro-term`: `packaging/appdata/cool-retro-term.appdata.xml`
- [ ] `cubiomes-viewer`: `etc/com.github.cubitect.cubiomes-viewer.metainfo.xml`
- [ ] `doomrunner`: `Install/XDG/io.github.Youda008.DoomRunner.appdata.xml`
- [ ] `jamesdsp`: `meta/flatpak/me.timschneeberger.jdsp4linux.metainfo.xml`
- [ ] `jamesdsp-pulse`: `meta/flatpak/me.timschneeberger.jdsp4linux.metainfo.xml`
- [ ] `klayout`: `etc/klayout.metainfo.xml`
- [ ] `librecad`: `desktop/org.librecad.librecad.appdata.xml`
- [ ] `mandelbulber`: `mandelbulber2/deploy/linux/com.github.buddhi1980.mandelbulber2.metainfo.xml`
- [ ] `moolticute`: `data/moolticute.metainfo.xml`
- [ ] `openterface-qt`: `packaging/appimage/openterfaceQT.appdata.xml`
- [ ] `pgmodeler`: `pgmodeler.appdata.xml`
- [ ] `qdirstat`: `metainfo/io.github.shundhammer.qdirstat.metainfo.xml`
- [ ] `qtikz`: `data/ktikz.appdata.xml`
- [ ] `sigdigger`: `Scripts/SigDigger.appdata.xml`
- [ ] `simulide`: `resources/com.simulide.simulide.metainfo.xml`
- [ ] `tux-manager`: `packaging/data/io.github.benapetr.TuxManager.metainfo.xml`
- [ ] `vokoscreen-ng`: `info-licences-changelog-install/Flatpak/vokoscreen-flatpak-qt/vokoscreenNG.appdata.xml`
- [ ] `wahjam`: `qtclient/net.jammr.jammr.metainfo.xml`
- [ ] `xaos`: `xdg/xaos.appdata.xml`
- [ ] `zegrapher`: `appdata/ZeGrapher.appdata.xml`

### js (16)

- [ ] `antares`: `assets/flatpak/it.fabiodistasio.AntaresSQL.metainfo.xml`
- [ ] `ente-desktop`: `desktop/build/io.ente.photos.appdata.xml`
- [ ] `iptvnator`: `apps/electron-backend/linux/com.fourgray.iptvnator.metainfo.xml`
- [ ] `kando`: `appstream/menu.kando.Kando.metainfo.xml`
- [ ] `legcord`: `meta/app.legcord.Legcord.metainfo.xml`
- [ ] `losslesscut`: `no.mifi.losslesscut.appdata.xml`
- [ ] `marktext`: `packages/desktop/build/linux/marktext.appdata.xml`
- [ ] `notion-electron`: `dev/flatpak/io.github.anechunaev.notion-electron.metainfo.xml`
- [ ] `penpot-desktop`: `build/flatpak/com.authormore.penpotdesktop.metainfo.xml`
- [ ] `pocket-casts`: `flatpak/tech.feliciano.pocket-casts.appdata.xml`
- [ ] `r2modman`: `flatpak/io.github.ebkr.r2modman.metainfo.xml`
- [ ] `stoat-desktop`: `chat.stoat.StoatDesktop.metainfo.xml`
- [ ] `teams-for-linux`: `com.github.IsmaelMartinez.teams_for_linux.appdata.xml`
- [ ] `threema-desktop`: `ch.threema.threema-web-desktop.metainfo.xml`
- [ ] `vacuum-tube`: `flatpak/rocks.shy.VacuumTube.metainfo.xml`
- [ ] `ytdownloader`: `flatpak/io.github.aandrew_me.ytdn.metainfo.xml`

### dotnet (13)

- [ ] `am2rlauncher`: `AM2RLauncher/distribution/linux/AM2RLauncher.appdata.xml`
- [ ] `denaro`: `NickvisionMoney.Shared/Linux/org.nickvision.money.metainfo.xml.in`
- [ ] `galaxy-buds-client`: `meta/flatpak/me.timschneeberger.GalaxyBudsClient.metainfo.xml`
- [ ] `godot3-mono`: `misc/dist/linux/org.godotengine.Godot.appdata.xml`
- [ ] `knossosnet`: `packaging/linux/knossos.metainfo.xml.in`
- [ ] `libation`: `Source/LoadByOS/LinuxConfigApp/com.getlibation.Libation.metainfo.xml`
- [ ] `naps2`: `NAPS2.Setup/config/linux/com.naps2.Naps2.metainfo.xml`
- [ ] `olympus-unwrapped`: `lib-linux/io.github.everestapi.Olympus.metainfo.xml`
- [ ] `openra`: `packaging/linux/openra.metainfo.xml.in`
- [ ] `pixieditor`: `assets/flatpak/net.pixieditor.PixiEditor.metainfo.xml`
- [ ] `sourcegit`: `build/resources/appimage/sourcegit.appdata.xml`
- [ ] `tagger`: `NickvisionTagger.Shared/Linux/org.nickvision.tagger.metainfo.xml.in`
- [ ] `wheelwizard`: `Flatpak/io.github.TeamWheelWizard.WheelWizard.metainfo.xml`

### go (9)

- [ ] `aerion`: `build/flatpak/io.github.hkdb.Aerion.metainfo.xml`
- [ ] `dankcalendar`: `assets/com.danklinux.dankcalendar.metainfo.xml`
- [ ] `geteduroam`: `cmd/geteduroam-gui/flatpak/app.eduroam.geteduroam.metainfo.xml`
- [ ] `micro`: `data/io.github.zyedidia.micro.metainfo.xml`
- [ ] `picocrypt`: `dist/flatpak/io.github.picocrypt.Picocrypt.metainfo.xml`
- [ ] `picocrypt-ng`: `dist/linux/io.github.picocrypt_ng.Picocrypt-NG.metainfo.xml`
- [ ] `rymdport`: `internal/assets/unix/io.github.jacalz.rymdport.appdata.xml`
- [ ] `seabird`: `dev.skynomads.Seabird.appdata.xml`
- [ ] `supersonic`: `res/io.github.dweymouth.supersonic.appdata.xml`

### flutter (7)

- [ ] `commet-chat`: `commet/linux/flatpak/chat.commet.commetapp.metainfo.xml`
- [ ] `mhabit`: `configs/flatpak_builder/io.github.friesi23.mhabit.metainfo.xml`
- [ ] `pied`: `flatpak/com.mikeasoft.pied.metainfo.xml`
- [ ] `plezy`: `linux/packaging/flatpak/com.edde746.plezy.metainfo.xml`
- [ ] `sly`: `packaging/linux/page.kramo.Sly.metainfo.xml`
- [ ] `tts-mod-vault`: `linux/io.github.markomijic.tts_mod_vault.metainfo.xml`
- [ ] `yubioath-flutter`: `resources/com.yubico.yubioath.appdata.xml`

### meson (5)

- [ ] `cie-middleware-linux`: `data/app.m0rf30.cieid.metainfo.xml`
- [ ] `orbvis`: `flatpak/io.github.wojciech_graj.OrbVis.appdata.xml`
- [ ] `streamcontroller`: `flatpak/com.core447.StreamController.metainfo.xml`
- [ ] `xclicker`: `assets/xyz.xclicker.xclicker.metainfo.xml`
- [ ] `xemu`: `xemu.metainfo.xml`

### jvm (4)

- [ ] `coulomb`: `app/src/main/resources/io.github.hamza_algohary.Coulomb.metainfo.xml`
- [ ] `freeplane`: `debian-meta-data/org.freeplane.App.metainfo.xml`
- [ ] `freerouting`: `scripts/build/appimage/app.freerouting.Freerouting.metainfo.xml`
- [ ] `jchempaint`: `appstream/io.github.jchempaint.JChemPaint.metainfo.xml`

### electron (1)

- [ ] `aonsoku`: `flatpak/io.github.victoralvesf.aonsoku.metainfo.xml`

Assisted-by: Claude:claude-opus-5-5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574149
