From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mpv on darwin get huge closure size after apple-sdk/swift rework
Date: Mon, 18 Nov 2024 03:46:53 +0000
Message-ID: <356861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356861
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Mpv closure size on darwin jumped from 1.69G to 3.04G after the rework, 1.3G more.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Upgrade to recent nixpkgs-unstable
2. Compare the closure size

nix store diff-closures
```
$ nix store diff-closures /nix/store/di4ygnyakj2axm8viv06rsjw19p8xd1r-mpv-0.39.0 /nix/store/4krl53y85p1l7hf4q2rvv947cjxz92dq-mpv-0.39.0
MoltenVK: 1.2.9 → 1.2.11, +78.6 KiB
SDL2: +42.9 KiB
apple-sdk: ∅ → 11.3, 13.3, +514041.7 KiB
bash: 5.2p32 → 5.2p37
cctools: ∅ → 1010.6, +5207.2 KiB
cctools-binutils-darwin: ∅ → 1010.6
cctools-binutils-darwin-wrapper: ∅ → 1010.6, +34.3 KiB
celt: -35.3 KiB
cjson: ∅ → 1.7.18, +95.3 KiB
clang: +64254.4 KiB
clang-wrapper: ∅ → 15.0.7, +64.7 KiB
compiler-rt-libc: +1957.5 KiB
coreutils: ∅ → 9.5, +1549.8 KiB
cups-headers: ∅ → 2.4.11, +368.7 KiB
darwin-deployment-target-hook: ∅ → 11.0
dav1d: 1.4.3 → 1.5.0, -26.3 KiB
expand-response: ∅ → ε, +50.2 KiB
expat: 2.6.3 → 2.6.4
ffmpeg: 7.0.2 → 7.1, +214.2 KiB
fribidi: 1.0.15 → 1.0.16
glib: 2.80.4 → 2.82.1, +62.1 KiB
glslang: 14.3.0 → 15.0.0, -2095.9 KiB
gnugrep: ∅ → 3.11, +339.0 KiB
harfbuzz: 9.0.0 → 10.0.1
ld64: ∅ → 951.9, +5057.1 KiB
libSystem-B: ∅ → ε
libarchive: 3.7.4 → 3.7.7
libcxx: ∅ → 15.0.7, +6822.8 KiB
libdeflate: 1.21 → 1.22
libdovi: +138.5 KiB
libdvdcss: ∅ → 1.4.3, +225.2 KiB
libdvdnav: ∅ → 6.1.1, +213.6 KiB
libdvdread: ∅ → 6.1.3, +352.4 KiB
libedit: ∅ → 20240808-3.1, +241.8 KiB
libffi: -119.8 KiB
libiconv: 99 → 107, -44796.7 KiB
libjpeg-turbo: 3.0.3 → 3.0.4
libmpg123: 1.32.7 → 1.32.8, +104.8 KiB
libogg: ∅ → 1.3.5, +69.9 KiB
libresolv: ∅ → 83, +258.8 KiB
librist: ∅ → 0.2.10, +527.6 KiB
libsbuf: ∅ → 14.1.0, +58.2 KiB
libtapi: ∅ → 1500.0.12.3, +12217.1 KiB
libutil: ∅ → 72, +74.5 KiB
libvorbis: -18.2 KiB
libvpx: 1.14.1 → 1.15.0
libwebp: -34.4 KiB
libxml2: 2.12.7 → ∅, -1403.2 KiB
llvm: +130621.9 KiB
mbedtls: ∅ → 3.6.2, +13631.3 KiB
mpdecimal: ∅ → 4.0.0, +218.4 KiB
mpv: -3795.9 KiB
ncurses: 6.4 → ∅, -2667.1 KiB
python3: 3.12.6 → 3.12.7, +1287.0 KiB
swift: +673363.4 KiB
swift-driver: ∅ → 5.8, +26540.4 KiB
swift-wrapper: ∅ → 5.8, +36.7 KiB
unbound: 1.21.0 → 1.21.1
vulkan-loader: 1.3.290.0 → 1.3.296.0, +33.7 KiB
xar-minimal: ∅ → 501, +152.3 KiB
xcbuild: ∅ → 0.1.1-unstable-2019-11-20, +5087.8 KiB
xz: 5.6.2 → 5.6.3
zlib: -366.8 KiB
```
nvd diff
```
$ nvd diff /nix/store/di4ygnyakj2axm8viv06rsjw19p8xd1r-mpv-0.39.0 /nix/store/4krl53y85p1l7hf4q2rvv947cjxz92dq-mpv-0.39.0               
<<< /nix/store/di4ygnyakj2axm8viv06rsjw19p8xd1r-mpv-0.39.0
>>> /nix/store/4krl53y85p1l7hf4q2rvv947cjxz92dq-mpv-0.39.0
Version changes:
[U.]  #01  MoltenVK          1.2.9 -> 1.2.11
[U*]  #02  bash              5.2p32 -> 5.2p37
[C.]  #03  clang             15.0.7-lib, 16.0.6, 16.0.6-lib -> 15.0.7, 15.0.7-lib, 16.0.6, 16.0.6-lib
[C.]  #04  compiler-rt-libc  15.0.7 -> 15.0.7, 15.0.7-dev
[U.]  #05  dav1d             1.4.3 -> 1.5.0
[U.]  #06  expat             2.6.3 -> 2.6.4
[U*]  #07  ffmpeg            7.0.2-data, 7.0.2-lib -> 7.1-data, 7.1-lib
[U.]  #08  fribidi           1.0.15 -> 1.0.16
[U.]  #09  glib              2.80.4 -> 2.82.1
[U.]  #10  glslang           14.3.0 -> 15.0.0
[U.]  #11  harfbuzz          9.0.0 -> 10.0.1
[U*]  #12  libarchive        3.7.4-lib -> 3.7.7-lib
[C*]  #13  libcxx            16.0.6 x2, 16.0.6-dev -> 15.0.7, 15.0.7-dev, 16.0.6, 16.0.6-dev
[U.]  #14  libdeflate        1.21 -> 1.22
[C.]  #15  libffi            3.4.6 x2 -> 3.4.6
[U*]  #16  libiconv          99 x2 -> 107, 107-dev
[U*]  #17  libjpeg-turbo     3.0.3 -> 3.0.4
[U.]  #18  libmpg123         1.32.7 -> 1.32.8
[U.]  #19  libvpx            1.14.1 -> 1.15.0
[C.]  #20  libxml2           2.12.7, 2.13.4 -> 2.13.4
[C.]  #21  llvm              15.0.7-lib, 16.0.6-lib -> 15.0.7-lib, 16.0.6, 16.0.6-lib
[C.]  #22  ncurses           6.4, 6.4.20221231 -> 6.4.20221231, 6.4.20221231-dev, 6.4.20221231-man
[U*]  #23  python3           3.12.6 -> 3.12.7
[C-]  #24  swift             5.8-lib -> 5.8, 5.8-lib
[U.]  #25  unbound           1.21.0-lib -> 1.21.1-lib
[U*]  #26  vulkan-loader     1.3.290.0 -> 1.3.296.0
[U.]  #27  xz                5.6.2 -> 5.6.3
[C*]  #28  zlib              1.3.1 x2 -> 1.3.1
Added packages:
[A.]  #01  apple-sdk                        11.3, 13.3
[A.]  #02  cctools                          1010.6, 1010.6-libtool
[A.]  #03  cctools-binutils-darwin          1010.6
[A.]  #04  cctools-binutils-darwin-wrapper  1010.6
[A.]  #05  cjson                            1.7.18
[A.]  #06  clang-wrapper                    15.0.7
[A.]  #07  coreutils                        9.5
[A.]  #08  cups-headers                     2.4.11 x2
[A.]  #09  darwin-deployment-target-hook    11.0
[A.]  #10  expand-response-params           <none>
[A.]  #11  gnugrep                          3.11
[A.]  #12  ld64                             951.9, 951.9-lib
[A.]  #13  libSystem-B                      <none>
[A.]  #14  libdvdcss                        1.4.3
[A+]  #15  libdvdnav                        6.1.1
[A.]  #16  libdvdread                       6.1.3
[A.]  #17  libedit                          20240808-3.1
[A.]  #18  libogg                           1.3.5
[A.]  #19  libresolv                        83, 83-dev
[A.]  #20  librist                          0.2.10
[A.]  #21  libsbuf                          14.1.0, 14.1.0-dev
[A.]  #22  libtapi                          1500.0.12.3
[A.]  #23  libutil                          72
[A.]  #24  mbedtls                          3.6.2
[A.]  #25  mpdecimal                        4.0.0
[A.]  #26  swift-driver                     5.8
[A+]  #27  swift-wrapper                    5.8
[A.]  #28  xar-minimal                      501-lib
[A.]  #29  xcbuild                          0.1.1-unstable-2019-11-20, 0.1.1-unstable-2019-11-20-xcrun
Closure size: 113 -> 152 (152 paths added, 113 paths removed, delta +39, disk usage +1.3GiB).
```
## Expected behavior

The closure size of mpv on darwin should be around 1.7G as before the appke-sdk/swift rework.

## Screenshots

Nix-tree before the rework:
https://github.com/user-attachments/assets/3c184ece-842f-4daa-b15b-6e8feb7cbccb

Nix-tree after the rework:
https://github.com/user-attachments/assets/dac35ee8-e529-4cd0-983c-885aab6de2d0

## Additional context

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Lix, like Nix) 2.91.1
 - channels(root): `""`
 - nixpkgs: `/nix/store/jfdpyszsgvsnz68y36qi65irx7r6a52q-source`

## Notify maintainers

@emilazy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356861
