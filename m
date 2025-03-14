From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clevis: stage-1-init: /init: line 570: clevis: not found
Date: Fri, 14 Mar 2025 07:27:32 +0000
Message-ID: <389750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389750
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since I upgraded to https://github.com/NixOS/nixpkgs/commit/10069ef4cf86 initrd can't find `clevis` anymore. I upgraded from https://github.com/NixOS/nixpkgs/commit/73cf49b8ad83. Here are the 2 generations I compare (144 works, 145 doesnt):
```
Generation   Build-date           NixOS version                 Kernel   Configuration Revision  Specialisation
145          2025-03-07 08:43:31  25.05beta763342.10069ef4cf86  6.12.17                          *
144          2025-03-06 16:38:18  25.05beta755230.73cf49b8ad83  6.12.14                          *
```With 145 I get the following `dmesg | grep "stage1-init"`
```
[    5.817232] stage-1-init: [Fri Mar 14 06:13:30 UTC 2025] udhcpc: lease of 192.168.178.10 obtained from 192.168.178.1, lease time 172800
[    5.861682] stage-1-init: [Fri Mar 14 06:13:30 UTC 2025] /init: line 570: clevis: not found
[   10.360064] stage-1-init: [Fri Mar 14 06:13:35 UTC 2025] No key available with this passphrase.
[   10.360750] stage-1-init: [Fri Mar 14 06:13:35 UTC 2025] Key File /clevis-crypted/decrypted failed!
[   10.361441] stage-1-init: [Fri Mar 14 06:13:35 UTC 2025] /clevis-crypted/decrypted is unavailable
[   10.362127] stage-1-init: [Fri Mar 14 06:13:35 UTC 2025] - failing back to interactive password prompt
[   13.680123] stage-1-init: [Fri Mar 14 06:13:38 UTC 2025] Passphrase for /dev/disk/by-partuuid/e718151b-ddb0-49e2-b5f9-117195ec6a5b:
[   16.021913] stage-1-init: [Fri Mar 14 06:13:40 UTC 2025] Verifying passphrase for /dev/disk/by-partuuid/e718151b-ddb0-49e2-b5f9-117195ec6a5b... - success
[   16.025664] stage-1-init: [Fri Mar 14 06:13:40 UTC 2025] starting device mapper and LVM...
```
With 144 I do not get explicit log messages about clevis and that failing back to password promt: The corresponding part looks like this:
```
[    5.857290] stage-1-init: [Fri Mar 14 06:35:12 UTC 2025] udhcpc: lease of 192.168.178.10 obtained from 192.168.178.1, lease time 172800
[    8.928756] stage-1-init: [Fri Mar 14 06:35:15 UTC 2025] starting device mapper and LVM...
```
### Steps to reproduce

1. Use
2. Add the following to your boot config to use clevis (and `tang` but I guess thats unrelated):
```nix
      clevis = {
        enable = true;
        useTang = true;
        devices = {
          crypted = {
            secretFile = /private/boot/crypted.jwe;
          };
        };
      };
```
Reboot system and observe `/init: line 570: clevis: not found`.

### Expected behaviour

Clevis should be invoked, and unlock the luks device using the secret. Boot should be successfull without failing back to interactive password prompt.

### Screenshots

_No response_

### Relevant log output
```console
nvd diff $(ls -d1v /nix/var/nix/profiles/system-{144,145}-link)
<<< /nix/var/nix/profiles/system-144-link
>>> /nix/var/nix/profiles/system-145-link
Version changes:
[U.]  #001  SDL2                                           2.30.11 -> 2.32.0
[U.]  #002  SDL2_ttf                                       2.22.0 -> 2.24.0
[U.]  #003  audit                                          4.0.2-bin, 4.0.2-lib -> 4.0.3-bin, 4.0.3-lib
[U.]  #004  aws-c-auth                                     0.8.0 -> 0.8.1
[U.]  #005  bc                                             1.07.1 -> 1.08.1
[C.]  #006  breeze-icons                                   5.116.0, 6.10.0 -> 5.116.0, 6.11.0
[U*]  #007  btrfs-progs                                    6.12 -> 6.13
[U.]  #008  coreutils                                      9.5 -> 9.6
[U*]  #009  coreutils-full                                 9.5, 9.5-info -> 9.6, 9.6-info
[U*]  #010  curl                                           8.11.1, 8.11.1-bin, 8.11.1-man -> 8.12.0, 8.12.0-bin, 8.12.0-man
[U.]  #011  dav1d                                          1.5.0, 1.5.0-dev -> 1.5.1, 1.5.1-dev
[U.]  #012  docker-buildx                                  0.19.3 -> 0.20.1
[U*]  #013  docker-compose                                 2.32.4 -> 2.33.1
[U.]  #014  electron                                       32.3.1, 33.4.1 -> 33.4.2, 34.3.0
[U.]  #015  electron-unwrapped                             32.3.1, 33.4.1 -> 33.4.2
[U.]  #016  exiv2                                          0.28.4-lib -> 0.28.5-lib
[U.]  #017  firefox                                        135.0 -> 136.0
[U.]  #018  firefox-unwrapped                              135.0 -> 136.0
[U.]  #019  fluidsynth                                     2.4.2 -> 2.4.3
[U*]  #020  fontconfig                                     2.15.0, 2.15.0-bin, 2.15.0-dev, 2.15.0-lib -> 2.16.0, 2.16.0-bin, 2.16.0-dev, 2.16.0-lib
[U*]  #021  fzf                                            0.60.0, 0.60.0-man -> 0.60.2, 0.60.2-man
[U*]  #022  git                                            2.47.2, 2.47.2-doc -> 2.48.1, 2.48.1-doc
[U.]  #023  git-minimal                                    2.47.2 -> 2.48.1
[U.]  #024  gnome-shell-extension-caffeine                 55 -> 56
[U.]  #025  gnome-shell-extension-places-status-indicator  64 -> 66
[U.]  #026  gnome-shell-extension-pop-shell                1.2.0-unstable-2024-12-31 -> 1.2.0-unstable-2025-02-20
[U.]  #027  gnome-shell-extension-workspace-indicator      61 -> 63
[U.]  #028  gtest                                          1.15.2 -> 1.16.0
[U*]  #029  gtk+3                                          3.24.43, 3.24.43-dev -> 3.24.48, 3.24.48-dev
[U.]  #030  gumbo                                          0.12.3 -> 0.13.0
[U.]  #031  harfbuzz                                       10.1.0, 10.1.0-dev -> 10.2.0, 10.2.0-dev
[U.]  #032  harfbuzz-icu                                   10.1.0 -> 10.2.0
[U.]  #033  hwdata                                         0.391 -> 0.392
[U.]  #034  iana-etc                                       20240318 -> 20250108
[C.]  #035  icu4c                                          73.2, 74.2, 74.2-dev -> 73.2, 75.1, 76.1, 76.1-dev
[U.]  #036  iniparser                                      4.2.4 -> 4.2.5
[U.]  #037  initrd-linux                                   6.12.14 -> 6.12.17
[U*]  #038  iproute2                                       6.12.0 -> 6.13.0
[C.]  #039  karchive                                       5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #040  kauth                                          5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #041  kbookmarks                                     5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[U.]  #042  kcmutils                                       6.10.0 -> 6.11.0
[C.]  #043  kcodecs                                        5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[U.]  #044  kcolorscheme                                   6.10.0 -> 6.11.0
[C.]  #045  kcompletion                                    5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #046  kconfig                                        5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #047  kconfigwidgets                                 5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #048  kcoreaddons                                    5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #049  kcrash                                         5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #050  kdbusaddons                                    5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[U.]  #051  kdeclarative                                   6.10.0 -> 6.11.0
[C.]  #052  kdoctools                                      5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #053  kglobalaccel                                   5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #054  kguiaddons                                     5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #055  ki18n                                          5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #056  kiconthemes                                    5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #057  kio                                            5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[U.]  #058  kirigami                                       6.10.0 -> 6.11.0
[C.]  #059  kitemviews                                     5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #060  kjobwidgets                                    5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #061  knotifications                                 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[U.]  #062  kparts                                         6.10.0 -> 6.11.0
[U.]  #063  kpty                                           6.10.0 -> 6.11.0
[C.]  #064  kservice                                       5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #065  ktextwidgets                                   5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #066  kwallet                                        5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #067  kwidgetsaddons                                 5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #068  kwindowsystem                                  5.116.0, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-dev, 6.11.0
[C.]  #069  kxmlgui                                        5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[U.]  #070  lcms2                                          2.16 -> 2.17
[U.]  #071  libX11                                         1.8.10, 1.8.10-dev -> 1.8.11, 1.8.11-dev
[U.]  #072  libajantv2                                     17.1.0 -> 17.1.3
[U.]  #073  libexif                                        0.6.24 -> 0.6.25
[U.]  #074  libical                                        3.0.18 -> 3.0.19
[U.]  #075  libimagequant                                  4.3.3 -> 4.3.4
[U.]  #076  libinput                                       1.27.0 -> 1.27.1
[U.]  #077  liblc3                                         1.1.1 -> 1.1.2
[U.]  #078  libmtp                                         1.1.21 -> 1.1.22
[U.]  #079  libphonenumber                                 8.13.53 -> 8.13.55
[U.]  #080  libpng                                         1.6.43 -> 1.6.46
[U.]  #081  libpng-apng                                    1.6.43, 1.6.43-dev -> 1.6.46, 1.6.46-dev
[U.]  #082  libportal                                      0.9.0 -> 0.9.1
[U.]  #083  libportal-gtk4                                 0.9.0 -> 0.9.1
[U.]  #084  libpq                                          17.2 -> 17.4
[U.]  #085  librsvg                                        2.58.3 -> 2.59.2
[U.]  #086  libseccomp                                     2.5.5-lib -> 2.6.0-lib
[U.]  #087  libtasn1                                       4.19.0 -> 4.20.0
[U.]  #088  liburing                                       2.8 -> 2.9
[U.]  #089  libzip                                         1.11.2 -> 1.11.3
[U.]  #090  linux                                          6.12.14, 6.12.14-modules, 6.12.14-modules-shrunk -> 6.12.17, 6.12.17-modules, 6.12.17-modules-shrunk
[U*]  #091  lvm2                                           2.03.29, 2.03.29-bin, 2.03.29-lib, 2.03.29-man -> 2.03.30, 2.03.30-bin, 2.03.30-lib, 2.03.30-man
[U.]  #092  mesa                                           24.3.4, 24.3.4-drivers, 24.3.4-opencl -> 25.0.1, 25.0.1-drivers
[U.]  #093  mupdf                                          1.25.2, 1.25.2-bin -> 1.25.3, 1.25.3-bin
[U*]  #094  ncurses                                        6.4.20221231, 6.4.20221231-man -> 6.5, 6.5-man
[U*]  #095  networkmanager                                 1.48.10, 1.48.10-doc, 1.48.10-man -> 1.50.2, 1.50.2-doc, 1.50.2-man
[U.]  #096  nixos-system-chameleon                         25.05beta755230.73cf49b8ad83 -> 25.05beta763342.10069ef4cf86
[U.]  #097  nodejs                                         22.13.1 -> 22.14.0
[U.]  #098  npth                                           1.7 -> 1.8
[C.]  #099  nss                                            3.101.2, 3.108 -> 3.101.2, 3.109
[U.]  #100  nss-cacert                                     3.107, 3.107-p11kit -> 3.108, 3.108-p11kit
[U.]  #101  obsidian                                       1.8.4 -> 1.8.9
[U.]  #102  openblas                                       0.3.28 -> 0.3.29
[U.]  #103  openfortivpn                                   1.22.1 -> 1.23.1
[U*]  #104  openssh                                        9.9p1 -> 9.9p2
[U.]  #105  openssl                                        3.3.2, 3.3.2-bin, 3.3.2-dev -> 3.4.1, 3.4.1-bin, 3.4.1-dev
[U.]  #106  plasma-activities                              6.3.0 -> 6.3.2
[U*]  #107  power-profiles-daemon                          0.23 -> 0.30
[U.]  #108  prison                                         6.10.0 -> 6.11.0
[U.]  #109  protobuf-c                                     1.5.0-lib -> 1.5.1-lib
[U.]  #110  purpose                                        6.10.0 -> 6.11.0
[C.]  #111  python3                                        3.11.11, 3.12.8 x2, 3.12.8-env x4 -> 3.11.11, 3.12.9 x2, 3.12.9-env x4
[U.]  #112  qqc2-desktop-style                             6.10.0 -> 6.11.0
[U.]  #113  s2n-tls                                        1.5.10 -> 1.5.11
[U.]  #114  serd                                           0.32.2 -> 0.32.4
[U.]  #115  signal-desktop                                 7.42.0 -> 7.44.0
[C.]  #116  solid                                          5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[C.]  #117  sonnet                                         5.116.0, 5.116.0-bin, 5.116.0-dev, 6.10.0 -> 5.116.0, 5.116.0-bin, 5.116.0-dev, 6.11.0
[U.]  #118  sord                                           0.16.16 -> 0.16.18
[U.]  #119  sqlite                                         3.47.2, 3.47.2-bin, 3.47.2-dev -> 3.48.0, 3.48.0-bin, 3.48.0-dev
[U.]  #120  sratom                                         0.6.16 -> 0.6.18
[U.]  #121  threadweaver                                   6.10.0 -> 6.11.0
[U.]  #122  thunderbird                                    128.6.1esr -> 128.7.1esr
[U.]  #123  thunderbird-unwrapped                          128.6.1esr -> 128.7.1esr
[U.]  #124  umockdev                                       0.19.0 -> 0.19.1
[U*]  #125  util-linux                                     2.39.4-bin, 2.39.4-lib, 2.39.4-login, 2.39.4-man, 2.39.4-mount, 2.39.4-swap -> 2.40.4-bin, 2.40.4-lib, 2.40.4-login, 2.40.4-man, 2.40.4-mount, 2.40.4-swap
[U.]  #126  util-linux-minimal                             2.39.4-bin, 2.39.4-lib, 2.39.4-login, 2.39.4-mount, 2.39.4-swap -> 2.40.4-bin, 2.40.4-lib, 2.40.4-login, 2.40.4-mount, 2.40.4-swap
[U.]  #127  vscode                                         1.97.2 -> 1.98.0
[U.]  #128  wavpack                                        5.7.0 -> 5.8.1
[U.]  #129  wayland-protocols                              1.39 -> 1.40
[U*]  #130  which                                          2.21 -> 2.23
[U.]  #131  wireless-regdb                                 2024.10.07-zstd -> 2025.02.20-zstd
[U.]  #132  xfsprogs                                       6.12.0, 6.12.0-bin -> 6.13.0, 6.13.0-bin
[U.]  #133  xkeyboard-config                               2.43 -> 2.44
[U.]  #134  xmlsec                                         1.3.6 -> 1.3.7
[U.]  #135  xwayland                                       24.1.5 -> 24.1.6
[U*]  #136  xz                                             5.6.3, 5.6.3-bin, 5.6.3-dev, 5.6.3-doc, 5.6.3-man -> 5.6.4, 5.6.4-bin, 5.6.4-dev, 5.6.4-doc, 5.6.4-man
[U.]  #137  zoom                                           6.3.6.6315 -> 6.3.10.7150
Removed packages:
[R.]  #1  SPIRV-LLVM-Translator  19.1.0
[R.]  #2  desktop-file-utils     0.28
[R.]  #3  libclc                 19.1.7, 19.1.7-dev
Closure size: 6889 -> 6884 (2451 paths added, 2456 paths removed, delta -5, disk usage -200.8MiB).
```
### Additional context

My personal guess is, that it has something to do with the initrd-linux upgrade `6.12.14 -> 6.12.17` as can be observed by the nvd diff output I attached above.
I did my best to go through the initrd and clevis module files but I don't see any recent commits.

Please tell me if you need any additional output to investigate this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05beta755230.73cf49b8ad83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@JulienMalka @camillemndn
Thank you so much.
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389750
