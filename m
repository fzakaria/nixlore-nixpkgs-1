From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: masterpdfeditor: Crash with a pdf (missing fonts?)
Date: Fri, 23 May 2025 05:08:47 +0000
Message-ID: <410040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410040
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I tried to open [this](https://www.cbp.gov/sites/default/files/2024-05/cbp_form_3299_0.pdf) pdf and it crashed.

```
$ masterpdfeditor5 /tmp/cbp_form_3299_0.pdf  
23:02:42 21.05.25  Main:  Open one window: 1
OpenSSL version number "30400010"
23:02:42 21.05.25  Registration:  Error: REG06
23:02:42 21.05.25  Main:  Main window initilization finished
23:02:42 21.05.25  MainWindow:  Fetched files from context menu: 0
23:02:42 21.05.25  MainWindow:  Open with: 1
23:02:42 21.05.25  MainWindow:  Combine files: 0
23:02:42 21.05.25  MainWindow:  Try open file: /tmp/cbp_form_3299_0.pdf
masterpdfeditor5: ../fpdf/xfa/src/fxfa/src/app/xfa_fwltheme.cpp:87: virtual FWL_ERR CXFA_FWLTheme::Initialize(): Assertion `NULL != m_pCalendarFont' failed.
Aborted (core dumped)
```

Tried the same in distrobox with fedora container and it opened up fine.

```
$ masterpdfeditor5 /tmp/cbp_form_3299_0.pdf 
05:00:19 23.05.25  Main:  Open one window: 1
05:00:19 23.05.25  Registration:  Error: REG06
05:00:19 23.05.25  Main:  Main window initilization finished
05:00:19 23.05.25  MainWindow:  Fetched files from context menu: 0
05:00:19 23.05.25  MainWindow:  Open with: 1
05:00:19 23.05.25  MainWindow:  Combine files: 0
05:00:19 23.05.25  MainWindow:  Try open file: /tmp/cbp_form_3299_0.pdf
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._UTRG____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%UTRG____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/UTRG____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTRG____.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTRG____.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/UTRG____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/UTRG____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0582bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0582bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0582bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0582bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0582bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0582bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0582bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0611bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0611bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0611bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0611bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0611bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0611bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0611bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0419bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0419bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0419bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0419bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0419bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0419bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0419bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0632bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0632bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0632bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0632bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0632bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0632bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0632bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._UTB_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%UTB_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/UTB_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTB_____.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTB_____.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/UTB_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/UTB_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0648bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0648bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0648bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0648bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0648bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0648bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0648bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0649bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0649bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0649bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0649bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0649bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0649bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0649bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._fonts.dir'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%fonts.dir'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/fonts.dir'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/fonts.dir/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/fonts.dir/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/fonts.dir'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/fonts.dir'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._UTI_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%UTI_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/UTI_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTI_____.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTI_____.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/UTI_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/UTI_____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0633bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0633bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0633bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0633bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0633bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0633bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0633bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._UTBI____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%UTBI____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/UTBI____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTBI____.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/UTBI____.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/UTBI____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/UTBI____.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._fonts.scale'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%fonts.scale'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/fonts.scale'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/fonts.scale/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/fonts.scale/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/fonts.scale'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/fonts.scale'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/._c0583bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/%c0583bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.AppleDouble/c0583bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0583bt_.afm/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/c0583bt_.afm/rsrc'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/resource.frk/c0583bt_.afm'
FT_Stream_Open: could not open `/usr/share/X11/fonts/Type1/.resource/c0583bt_.afm'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/._fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/%fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/.AppleDouble/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/fonts.dir/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/fonts.dir/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/resource.frk/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/.resource/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/._fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/%fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/.AppleDouble/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/fonts.scale/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/fonts.scale/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/resource.frk/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-mono-fonts/.resource/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/._fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/%fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/.AppleDouble/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/fonts.dir/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/fonts.dir/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/resource.frk/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/.resource/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/._fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/%fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/.AppleDouble/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/fonts.scale/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/fonts.scale/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/resource.frk/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-serif-fonts/.resource/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/._fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/%fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/.AppleDouble/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/fonts.scale/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/fonts.scale/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/resource.frk/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/.resource/fonts.scale'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/._fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/%fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/.AppleDouble/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/fonts.dir/..namedfork/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/fonts.dir/rsrc'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/resource.frk/fonts.dir'
FT_Stream_Open: could not open `/usr/share/fonts/liberation-sans-fonts/.resource/fonts.dir'
05:00:19 23.05.25  Autosave Manager:  Autosave off, no file was added.
05:00:19 23.05.25  MainWindow:  After open file: /tmp/cbp_form_3299_0.pdf bool: 0
05:00:19 23.05.25  MainWindow:  Is open: 0
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
05:00:20 23.05.25  MainWindow:  Initialization finished
05:00:20 23.05.25  Main:  Show main window
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
  Logger:  Logger out
```

### Steps to reproduce

Download [this](https://www.cbp.gov/sites/default/files/2024-05/cbp_form_3299_0.pdf) pdf and open it.

### Expected behaviour

masterpdfeditor should load this file

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 25.05 (Warbler), 25.05.20250427.5461b7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/hpimnbshj9a3j18ja8hmxfsh76khxc66-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410040
