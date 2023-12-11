From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_appstream:_0.15.5_=E2=86=92_1.0.1?=
Date: Mon, 11 Dec 2023 01:57:56 +0000
Message-ID: <273297.c1849206973@nixpkgs.nixlore.dev>
In-Reply-To: <273297@nixpkgs.nixlore.dev>
References: <273297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273297#issuecomment-1849206973
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review finished for f5848343cc19b969a64e3e3f0f52d0f7ea2648a3. I think all failing builds are not related. The builds are on build01 build box.

Result of `nixpkgs-review pr 273297` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gnome-resources
- gnomeExtensions.easyScreenCast
- golden-cheetah-bin
- lua52Packages.nfd
- lua53Packages.nfd
- lua54Packages.nfd
- luaPackages.nfd
- textpieces

  3 packages blacklisted:

- appimage-run-tests
- nixos-install-tools
- tests.nixos-functions.nixos-test

  5 packages failed to build:
citations
```
mesonCheckPhase flags: ''
1/4 validate-desktop        OK               0.01s
2/4 validate-gschema        OK               0.01s
3/4 Cargo clippy            FAIL             0.01s   exit status 101
>>> MALLOC_PERTURB_=130 PATH=/app/bin:/usr/bin:/usr/lib/sdk/rust-stable/bin:/usr/lib/sdk/llvm14/bin CARGO_HOME=/build/source/build/cargo-home /nix/store/4myq3g6xjg7x51hbxdbllyn273ggby8q-cargo-1.73.0/bin/cargo clippy --no-deps --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release

4/4 Cargo tests             OK               1.77s

Ok:                 3
Expected Fail:      0
Fail:               1
Unexpected Pass:    0
Skipped:            0
Timeout:            0
```
flexoptix-app
```
building '/nix/store/5qvgbx66lnv0941kn2p7w5ad49z0ybd6-flexoptix-app-5.16.0-latest.AppImage.drv'...

trying https://flexbox.reconfigure.me/download/electron/linux/x64/FLEXOPTIX%20App.5.16.0-latest.AppImage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   196    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download flexoptix-app-5.16.0-latest.AppImage from any mirror
```
pureref
```
building '/nix/store/zxskpfivk4i7aayp8cs6rgb33h4j5brh-PureRef-1.11.1_x64.Appimage.drv'...

***
Unfortunately, we cannot download file PureRef-1.11.1_x64.Appimage automatically.
Please go to https://www.pureref.com/download.php to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage
or
  nix-prefetch-url --type sha256 file:///path/to/PureRef-1.11.1_x64.Appimage

***
```
radicle-upstream
```
setting interpreter of /nix/store/aqhbbfds1k4lzfad8l86yhf61x994npj-git-remote-rad-0.3.0/bin/git-remote-rad
searching for dependencies of /nix/store/aqhbbfds1k4lzfad8l86yhf61x994npj-git-remote-rad-0.3.0/bin/git-remote-rad
    libgcc_s.so.1 -> not found!
auto-patchelf: 1 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/aqhbbfds1k4lzfad8l86yhf61x994npj-git-remote-rad-0.3.0/bin/git-remote-rad
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
...
...
error: builder for '/nix/store/sfp4k6im7xb4glqxfp09nxakmlhlqh7r-git-remote-rad-0.3.0.drv' failed with exit code 1;
error: 1 dependencies of derivation '/nix/store/n1yprpa9dm1z2c97q39pihnzllnz684d-radicle-upstream-0.3.0.drv' failed to build
```
surge
```
# surge-headless: 1.9.0.91069f8 built: 2021-04-21 11:20:22

~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
surge-headless is a Catch v2.13.7 host application.
Run with -? for options

-------------------------------------------------------------------------------
Every Oscillator Plays
  Oscillator type Wavetable
-------------------------------------------------------------------------------
/build/surge/src/headless/UnitTestsDSP.cpp:781
...............................................................................

/build/surge/src/headless/UnitTestsDSP.cpp:806: FAILED:
  REQUIRE( sumAbsOut > 1 )
with expansion:
  0.24693f > 1

-------------------------------------------------------------------------------
Every Oscillator Plays
  Oscillator type Window
-------------------------------------------------------------------------------
/build/surge/src/headless/UnitTestsDSP.cpp:781
...............................................................................

/build/surge/src/headless/UnitTestsDSP.cpp:806: FAILED:
  REQUIRE( sumAbsOut > 1 )
with expansion:
  0.07962f > 1

===============================================================================
test cases:      59 |      58 passed | 1 failed
assertions: 4630280 | 4630278 passed | 2 failed
```
  667 packages built:

- Sylk
- adapta-gtk-theme
- ajour
- alfis
- altair
- amberol
- anytype
- appimage-run
- appstream
- appstream.dev
- appstream.installedTests
- arduino-ide
- ashpd-demo
- authenticator
- autokey
- autokey.dist
- bada-bib
- badlion-client
- banking
- baobab (gnome.baobab)
- bazecor
- beekeeper-studio
- beeper
- bespokesynth
- bespokesynth-with-vst2
- betterdiscord-installer
- blackbox-terminal
- blanket
- bloomrpc
- blueberry
- blueprint-compiler
- boatswain
- bookworm
- bootstrap-studio
- bottles
- bottles-unwrapped
- breath-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgie.magpie
- budgie.magpie.debug
- budgie.magpie.dev
- budgie.magpie.devdoc
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- buttercup-desktop
- cambalache
- caprine-bin
- cartridges
- catnip-gtk4
- cavalier
- celeste
- celluloid
- cemu
- chrysalis
- cider
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.muffin
- cinnamon.muffin.dev
- cinnamon.muffin.man
- cinnamon.nemo
- cinnamon.nemo-fileroller
- cinnamon.nemo-python
- cinnamon.nemo-with-extensions
- cinnamon.nemo.dev
- cinnamon.pix
- cinnamon.warpinator
- cinnamon.xapp
- cinnamon.xapp.dev
- cinnamon.xreader
- cinnamon.xviewer
- clapper
- codux
- collision
- colloid-kde
- confy
- conjure
- contrast
- cozy-drive
- crypto-org-wallet
- d-spy
- d-spy.dev
- d-spy.lib
- davinci-resolve
- davinci-resolve-studio
- deepin.dde-launchpad
- deja-dup
- denaro
- denemo
- devdocs-desktop
- dialect
- diebahn
- dino
- dippi
- done
- dropbox-cli
- dropbox-cli.nautilusExtension
- dynamic-wallpaper
- eartag
- easyeffects
- easyeffects.debug
- eiciel
- eiciel.nautilusExtension
- elastic
- electron-mail
- electronplayer
- emblem
- emulsion-palette
- endeavour
- epiphany (gnome.epiphany)
- evince (gnome.evince)
- evince.dev (gnome.evince.dev)
- evince.devdoc (gnome.evince.devdoc)
- eyedropper
- fclones-gui
- firefly-desktop
- flare-signal
- flatpak
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- flatpak.dev
- flatpak.devdoc
- flatpak.doc
- flatpak.installedTests
- flatpak.man
- flowtime
- fluent-reader
- fluffychat
- fm
- foliate
- fractal
- fragments
- framesh
- fspy
- furtherance
- g4music
- gamemode
- gamemode.dev
- gamemode.lib
- gamemode.man
- gamemode.static
- geopard
- giara
- glom
- glom.dev
- glom.devdoc
- glom.doc
- glom.lib
- gnome-browser-connector
- gnome-builder
- gnome-builder.devdoc
- gnome-console
- gnome-decoder
- gnome-extension-manager
- gnome-feeds
- gnome-firmware
- gnome-frog
- gnome-obfuscate
- gnome-podcasts
- gnome-secrets
- gnome-solanum
- gnome-tecla
- gnome-text-editor
- gnome-tour
- gnome-usage
- gnome.file-roller
- gnome.ghex
- gnome.ghex.dev
- gnome.ghex.devdoc
- gnome.gnome-bluetooth
- gnome.gnome-bluetooth.dev
- gnome.gnome-bluetooth.devdoc
- gnome.gnome-bluetooth.man
- gnome.gnome-calculator
- gnome.gnome-calendar
- gnome.gnome-characters
- gnome.gnome-chess
- gnome.gnome-clocks
- gnome.gnome-contacts
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-flashback
- gnome.gnome-font-viewer
- gnome.gnome-initial-setup
- gnome.gnome-logs
- gnome.gnome-mahjongg
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-panel-with-modules
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-software
- gnome.gnome-sound-recorder
- gnome.gnome-sudoku
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.gnome-weather
- gnome.gpaste
- gnome.metacity
- gnome.mutter
- gnome.mutter.debug
- gnome.mutter.dev
- gnome.mutter.devdoc
- gnome.mutter.man
- gnome.mutter43 (pantheon.mutter)
- gnome.mutter43.debug (pantheon.mutter.debug)
- gnome.mutter43.dev (pantheon.mutter.dev)
- gnome.mutter43.devdoc (pantheon.mutter.devdoc)
- gnome.mutter43.man (pantheon.mutter.man)
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- gnome.nixos-gsettings-overrides
- gnome.polari
- gnome.sushi
- gnome.zenity
- gnomeExtensions.easyeffects-preset-selector
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnomeExtensions.system-monitor
- gnonograms
- gpu-viewer
- gradience
- grapejuice
- grapejuice.dist
- graphite-kde-theme
- gtkcord4
- gtranslator
- halftone
- hamsket
- headlines
- health
- helio-workstation
- helvum
- heroic
- hifile
- hqplayer-desktop
- hqplayer-desktop.doc
- hypnotix
- icon-library
- identity
- imaginer
- immersed-vr
- impression
- iotas
- irccloud
- jbrowse
- jetbrains-toolbox
- joplin-desktop
- junction
- karlender
- keet
- khronos
- kodelife
- kodi-cli
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.steam-launcher
- komikku
- kooha
- lact
- latte-dock
- layan-kde
- lbry
- ldtk
- ledger-live-desktop
- lens
- libadwaita
- libadwaita.dev
- libadwaita.devdoc
- libpanel
- libpanel.dev
- libpanel.devdoc
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.dosbox-pure
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed
- libretro.pcsx2
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.same_cdi
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.appstream-qt (plasma5Packages.appstream-qt)
- libsForQt5.appstream-qt.dev (plasma5Packages.appstream-qt.dev)
- libsForQt5.appstream-qt.installedTests (plasma5Packages.appstream-qt.installedTests)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.discover (plasma5Packages.discover)
- libsForQt5.flatpak-kcm (plasma5Packages.flatpak-kcm)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- lightdm-slick-greeter
- lightly-boehs
- lightly-qt
- livecaptions
- losslesscut-bin
- loupe
- lua51Packages.nfd
- luajitPackages.nfd
- ludusavi
- lunar-client
- lunatask
- lutris
- lutris-free
- lxi-tools-gui
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- mangohud
- mangohud.doc
- mangohud.man
- marktext
- mate.marco
- mate.mate-applets
- mate.mate-control-center
- mate.mate-indicator-applet
- mate.mate-media
- mate.mate-netbook
- mate.mate-notification-daemon
- mate.mate-panel
- mate.mate-power-manager
- mate.mate-screensaver
- mate.mate-sensors-applet
- mate.mate-settings-daemon-wrapped
- mate.mate-tweak
- mate.mate-tweak.dist
- mate.mate-utils
- mathpix-snipping-tool
- megaglest
- mendeley
- mepo
- metadata-cleaner
- meteo
- mission-center
- mobilecoin-wallet
- mockoon
- mojave-gtk-theme
- molotov
- monitor
- monophony
- motrix
- mousai
- museeks
- muzika
- mycrypto
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- neo4j-desktop
- netease-cloud-music-gtk
- newsflash
- nordic
- nordic.sddm
- notable
- notejot
- notesnook
- notion-app-enhanced
- nuclear
- openlens
- openraPackages_2019.engines.bleed
- openraPackages_2019.engines.playtest
- openra_2019 (openraPackages_2019.engines.release)
- openraPackages_2019.mods.ca
- openraPackages_2019.mods.d2
- openraPackages_2019.mods.dr
- openraPackages_2019.mods.gen
- openraPackages_2019.mods.kknd
- openraPackages_2019.mods.mw
- openraPackages_2019.mods.ra2
- openraPackages_2019.mods.raclassic
- openraPackages_2019.mods.rv
- openraPackages_2019.mods.sp
- openraPackages_2019.mods.ss
- openraPackages_2019.mods.ura
- openraPackages_2019.mods.yr
- osu-lazer-bin
- oversteer
- p3x-onenote
- paleta
- pantheon.appcenter
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.epiphany
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.sideload
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- passes
- pdfmm
- pentobi
- phoc
- phosh
- phosh-mobile-settings
- pika-backup
- planify
- plata-theme
- plexamp
- plots
- plots.dist
- pods
- polypane
- portfolio-filemanager
- prismlauncher
- prismlauncher-qt5
- prismlauncher-qt5-unwrapped
- prismlauncher-unwrapped
- protontricks
- protontricks.dist
- protonup-qt
- pwvucontrol
- python310Packages.xapp
- python311Packages.xapp
- qogir-kde
- qt6Packages.appstream-qt
- qt6Packages.appstream-qt.dev
- qt6Packages.appstream-qt.installedTests
- raider
- rambox
- raven-reader
- remnote
- requestly
- resources
- retroarch
- retroarchBare
- retroarchFull
- rnote
- rtfm
- rymcast
- saleae-logic-2
- satty
- sbclPackages.cl-gtk4_dot_adw
- schemes
- session-desktop
- setzer
- sfizz
- shortwave
- showmethekey
- simplex-chat-desktop
- snapshot
- snippetpixie
- sonixd
- spacedrive
- spot
- spotify
- spotifywm
- ssb-patchwork
- station
- steam (steamPackages.steam-fhsenv)
- steam-rom-manager
- steam-small (steamPackages.steam-fhsenv-small)
- steamPackages.steam-fhsenv-without-steam
- sticky
- symbolic-preview
- sysprof
- sysprof.dev
- sysprof.lib
- tagger
- tailor-gui
- tangram
- tev
- text-engine
- tilix
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- timeular
- todoist-electron
- touchosc
- trayscale
- trezor-suite
- trigger-control
- tuba
- tusk
- upscayl
- utterly-nord-plasma
- vala-language-server
- valent
- vcv-rack
- via
- vial
- video-trimmer
- vimPlugins.vCoolor-vim
- vimix-gtk-themes
- wacomtablet
- warp
- watchmate
- webfontkitgenerator
- whatip
- whitesur-gtk-theme
- whitesur-kde
- wike
- winetricks
- wingpanel-indicator-ayatana
- wl-color-picker
- wootility
- wordbook
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests
- xed-editor
- xlights
- xmonad_log_applet_mate
- xplayer
- ytmdesktop
- zecwallet-lite
- zettlr
- zrythm
- zulip
