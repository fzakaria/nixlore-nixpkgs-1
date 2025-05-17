From: "int0h" <int0h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino-ide: arduino-ide crashes with segfault/libxkbfile
Date: Sat, 17 May 2025 13:40:22 +0000
Message-ID: <407966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407966
X-GitHub-Login: int0h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Installing arduino-ide works, but after installing this board https://learn.adafruit.com/adafruit-feather-rp2040-with-usb-type-a-host/arduino-ide-setup it crashes with invalid memory access. Also after installation of the board it complains that it can't find `libxkbfile.so.1`

### Steps to reproduce

1. install package `arduino-ide`
2. install adafruit boardmanager (https://github.com/earlephilhower/arduino-pico/releases/download/global/package_rp2040_index.json)
3. select board rp2040-with-usb-type-a-host

### Expected behaviour

Nothing crashes ¯\_(ツ)_/¯

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Disclaimer: I'm extremely new to Nix/Nixos.

I think I managed to fix that by copy-pasting this file locally: https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ar/arduino-ide/package.nix

And modifying it like so:
```nix
{
  appimageTools,
  fetchurl,
  lib,
}:

let
  pname = "arduino-ide";
  version = "2.3.6";

  src = fetchurl {
    url = "https://github.com/arduino/arduino-ide/releases/download/${version}/arduino-ide_${version}_Linux_64bit.AppImage";
    hash = "sha256-3Zx6XRhkvAt1Erv13wF3p3lm3guRDYreh+ATBzoO6pk=";
  };

  appimageContents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
    substituteInPlace $out/share/applications/${pname}.desktop --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
  '';

  extraPkgs = pkgs: [ 
    pkgs.libsecret
    pkgs.xorg.libxkbfile
  ];

  meta = with lib; {
    description = "Open-source electronics prototyping platform";
    homepage = "https://www.arduino.cc/en/software";
    changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
    license = licenses.agpl3Only;
    mainProgram = "arduino-ide";
    maintainers = with maintainers; [ clerie ];
    platforms = [ "x86_64-linux" ];
  };
}
```
- I've added `pkgs.xorg.libxkbfile` - I have no idea if that the right way to fix the issue, but it silenced (or hopefully fixed) the `libxkbfile` related errors
- after that I still had SEGFAULT errors, so I updated the version of binary to download and hash for it:
```nix
version = "2.3.6";  #instead of 2.3.3
...
hash = "sha256-3Zx6XRhkvAt1Erv13wF3p3lm3guRDYreh+ATBzoO6pk=";
```
It seems like it resolves most of the issues and now it somewhat works, I manged to connect over serial port to the board. But I still see some JS out of memory issues 🤔 :
```

<--- Last few GCs --->

[115798:0x11bc00398000]   310665 ms: Mark-Compact 3782.3 (4091.1) -> 3777.6 (4094.1) MB, pooled: 4 MB, 1704.80 / 0.00 ms  (average mu = 0.108, current mu = 0.014) allocation failure; scavenge might not succeed
[115798:0x11bc00398000]   313524 ms: Mark-Compact 3785.3 (4094.1) -> 3780.6 (4097.4) MB, pooled: 1 MB, 2830.92 / 0.00 ms  (average mu = 0.054, current mu = 0.010) allocation failure; scavenge might not succeed


<--- JS stacktrace --->

FATAL ERROR: Reached heap limit Allocation failed - JavaScript heap out of memory
----- Native stack trace -----
```
But they don't crash the app apparently.

P.s. I would create a PR with changes instead, but as I said I'm too new to Nixos so I'd prefer someone more experienced to take a look at that

Some more info from `neofetch`:
```
OS: NixOS 24.11.716632.44a69ed68878 (Vicuna) x86_64 
Host: Framework FRANMDCP05 
Kernel: 6.6.85 
Uptime: 6 days, 2 hours, 31 mins 
Packages: 1388 (nix-system), 381 (nix-user) 
Shell: bash 5.2.37 
Resolution: 2256x1504 
DE: Plasma 6.2.5 (Wayland) 
WM: kwin 
Icons: breeze-dark [GTK2/3] 
Terminal: .konsole-wrappe 
CPU: AMD Ryzen 5 7640U w/ Radeon 760M Graphics (12) @ 4.971GHz 
GPU: AMD ATI Phoenix1 
Memory: 14250MiB / 62095MiB 
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.85, NixOS, 24.11 (Vicuna), 24.11.716632.44a69ed68878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@clerie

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407966
