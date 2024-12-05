From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-slicer: fix build for GCC 14
Date: Thu, 05 Dec 2024 16:36:41 +0000
Message-ID: <361477.c2520862609@nixpkgs.nixlore.dev>
In-Reply-To: <361477@nixpkgs.nixlore.dev>
References: <361477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361477#issuecomment-2520862609
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a build error from latest master with this applied:

```console
error: builder for '/nix/store/47j1v340k32jn3v46bjkzqi9k42xdzlr-super-slicer-2.4.58.5.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vfqwfnc0m23mlndi80amcfagyk3dddrn-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation super-slicer-2.4.58.5: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/PrusaSlicer.cpp')
       > substituteStream() in derivation super-slicer-2.4.58.5: WARNING: pattern list\(APPEND\ wxWidgets_LIBRARIES\ libexpat\) doesn't match anything in file 'src/CMakeLists.txt'
       > substituteStream() in derivation super-slicer-2.4.58.5: WARNING: pattern libexpat doesn't match anything in file 'src/libslic3r/CMakeLists.txt'
       > applying patch /nix/store/a1vdclpnypig8j0n419590qjk9vgqdki-superslicer-2.4.58.3-boost-1.79-port-v2.patch
       > patching file src/hints/HintsToPot.cpp
       > patching file src/libslic3r/AppConfig.cpp
       > patching file src/libslic3r/AppConfig.hpp
       > patching file src/libslic3r/LocalesUtils.cpp
       > patching file src/libslic3r/Preset.cpp
       > patching file src/slic3r/GUI/CreateMMUTiledCanvas.cpp
       > patching file src/slic3r/GUI/DesktopIntegrationDialog.cpp
       > patching file src/slic3r/GUI/GUI_App.cpp
       > patching file src/slic3r/GUI/HintNotification.cpp
       > patching file src/slic3r/GUI/Preferences.cpp
       > patching file src/slic3r/GUI/ScriptExecutor.cpp
       > applying patch /nix/store/xgd5yzxl0ln024327ipsz2kdjmdslcwf-meshboolean-const.patch
       > patching file src/libslic3r/MeshBoolean.cpp
       > Hunk #1 FAILED at 147.
       > 1 out of 1 hunk FAILED -- saving rejects to file src/libslic3r/MeshBoolean.cpp.rej
       For full logs, run 'nix log /nix/store/47j1v340k32jn3v46bjkzqi9k42xdzlr-super-slicer-2.4.58.5.drv'.
```

With an outright revert of 3c6f5c395b14e954ed1d902fe3fc90f20833c2c6, we're building.

I'm wondering if we shouldn't split up prusa-slicer and super-slicer - maybe with a common base - when the build is diverging like this.
