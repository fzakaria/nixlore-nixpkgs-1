From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Mon, 03 Jun 2024 19:15:57 +0000
Message-ID: <277721.c2145940817@nixpkgs.nixlore.dev>
In-Reply-To: <277721@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#issuecomment-2145940817
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to get this in but am a little hesitant because of the build failures. Re-running nixpkgs-review at the moment, it's not done but `gscan2pdf` tests fail and one probably unrelated failure for OpenJFX:
```
error: builder for '/nix/store/w0r4l7pk1n1dqfh3s5rxx77nilc29d5x-openjfx-modular-sdk-17.0.11-ga.drv' failed with exit code 1;
       last 30 log lines:
       > * Where:
       > Build file '/build/source/build.gradle' line: 3513
       >
       > * What went wrong:
       > A problem occurred evaluating root project 'source'.
       > > Could not resolve all files for configuration ':web:icu'.
       >    > Could not resolve :icu4c-73_1-data-bin-l.
       >      Required by:
       >          project :web
       >       > Could not resolve :icu4c-73_1-data-bin-l.
       >          > Could not get resource 'https://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/icu4c-73_1-data-bin-l.zip'.
       >             > Could not HEAD 'https://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/icu4c-73_1-data-bin-l.zip'.
       >                > download.eclipse.org
```
Edit: Results are in. I don't really understand what's the problem with `gscan2pdf` and `corretto11`. But `corretto17` builds, so maybe we can ignore it?

Result of `nixpkgs-review pr 277721` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- corretto19
- corretto19.debug
- javaPackages.openjfx15
- javaPackages.openjfx19
- javaPackages.openjfx20
- openjfx15
- openjfx19
- openjfx20

  7 packages failed to build:

- bluej
- corretto11
- corretto11.debug
- greenfoot
- gscan2pdf
- gscan2pdf.man
- scenic-view

  71 packages built:

- apkleaks
- apkleaks.dist
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- autopsy
- bisq-desktop
- cie-middleware-linux
- corretto17
- corretto17.debug
- corretto21
- corretto21.debug
- cryptomator
- diffoscope
- diffoscope.dist
- diffoscope.man
- experienced-pixel-dungeon
- fastddsgen
- fdroidserver
- fdroidserver.dist
- freenet
- freeplane
- ganttproject-bin
- ghidra
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.sleighdevtools
- gradle (gradle_8)
- gradle_6
- gradle_7
- jabref
- jadx
- openjfx11 (javaPackages.openjfx11)
- openjfx (javaPackages.openjfx17 ,openjfx17)
- openjfx21 (javaPackages.openjfx21)
- openjfx22 (javaPackages.openjfx22)
- jd-gui
- jextract
- jextract-21
- key
- kotlin-language-server
- ma1sd
- maptool
- mcaselector
- microsoft-identity-broker
- mindustry
- mindustry-server
- mindustry-wayland
- moneydance
- mucommander
- ns-usbloader
- olvid
- pattypan
- pdf-sign
- pdfchain
- pdfsam-basic
- pdftk
- pidginPackages.purple-signald
- quark-goldleaf
- rat-king-adventure
- rkpd2
- scenebuilder
- shattered-pixel-dungeon
- shorter-pixel-dungeon
- signald
- signaturepdf
- sparrow
- sparrow-unwrapped
- stirling-pdf
- summoning-pixel-dungeon

[scenic-view.log](https://github.com/user-attachments/files/15538945/scenic-view.log)
[gscan2pdf.log](https://github.com/user-attachments/files/15538946/gscan2pdf.log)
[corretto11.log](https://github.com/user-attachments/files/15538947/corretto11.log)
