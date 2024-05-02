From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glm: 0.9.9.8 -> 1.0.1, opensplat: 1.1.2 -> 1.1.3, fix frogatto's engine's build
Date: Thu, 02 May 2024 00:20:54 +0000
Message-ID: <308253.c2089328860@nixpkgs.nixlore.dev>
In-Reply-To: <308253@nixpkgs.nixlore.dev>
References: <308253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308253#issuecomment-2089328860
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308253` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- arrayfire
- forge
- linux-wallpaperengine
- shadered

  15 packages failed to build:

- EmptyEpsilon
- klipper-firmware
- klipper-flash
- openscad-unstable
- paperwork
- paperwork.dist
- python311Packages.paperwork-backend
- python311Packages.paperwork-backend.dist
- python311Packages.paperwork-shell
- python311Packages.paperwork-shell.dist
- python312Packages.kicad
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  150 packages built:

- advi
- anbox
- apostrophe
- arx-libertatis
- asymptote
- asymptote.doc
- asymptote.info
- asymptote.man
- asymptote.tex
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- bottles
- bottles-unwrapped
- calcmysky
- capture
- cemu
- clementine
- curv
- djv
- dune3d
- fastcap
- fastcap.doc
- frogatto
- gamescope
- gamescope-wsi
- giph
- glm
- glm.doc
- gource
- gscreenshot
- gscreenshot.dist
- horizon-eda
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- logstalgia
- lomiri.lomiri
- lomiri.lomiri-session
- lomiri.qtmir
- lomiri.qtmir.dev
- maim
- mame
- mame-tools (mame-tools.tools ,mame.tools)
- marble-marcher-ce
- mate.mate-gsettings-overrides
- mate.mate-wayland-session
- mir
- mir.dev
- miriway
- mujoco
- ne
- nuweb
- opencomposite
- opencomposite-helper
- openrw
- opensplat
- opensplatWithCuda
- opentx
- pb_cli
- performous
- projectm
- pymol
- pymol.dist
- python311Packages.horizon-eda
- python311Packages.kicad
- python311Packages.mujoco
- python311Packages.mujoco.dist
- python311Packages.pcbnewtransition
- python311Packages.pcbnewtransition.dist
- python311Packages.torchrl
- python311Packages.torchrl.dist
- python312Packages.horizon-eda
- python312Packages.mujoco
- python312Packages.mujoco.dist
- qmk
- qmk.dist
- recapp
- rofi-screenshot
- screenkey
- screenkey.dist
- shadershark
- slop
- solarus
- solarus-quest-editor
- solarus.dev
- solarus.lib
- stellarium
- superTux
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
- texlivePackages.asymptote
- texlivePackages.asymptote.info
- texlivePackages.asymptote.man
- texlivePackages.asymptote.tex
- texlivePackages.asymptote.texdoc
- tinygo
- unoconv
- vengi-tools
- vite
- vkmark
- wayfire
- wayfirePlugins.firedecor
- wayfirePlugins.focus-request
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wayfire-shadows
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- wayfirePlugins.windecor
- wayfirePlugins.wwp-switcher
- wf-config
- xrgears
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yaxg
- yosys-bluespec
- zettlr

----

kicad, pcbnewtransition, torchrl, and klipper all also fail on master, so I'll ignore those. What's a bit more mysterious to me are openscad-unstable and python311Packages.paperwork-backend. If I do something like
```bash
nix build --max-jobs 2 -vL --json --expr 'let pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/b4710c1ee583250f6b5ad7d9cf7cd58372bd8dca") { system = "x86_64-linux"; }; in pkgs.openscad-unstable.overrideAttrs { version = "change-to-force-rebuild"; }'
```
this fails on my machine, but without the `overrideAttrs`, it gets downloaded from cache. I suppose this is a reproducability issue?

[Edit:] Confirmed that openscad-unstable from this PR builds on a different machine. That machine is sadly too weak to build libreoffice, so I'll leave this PR as is.
