From: "ArtemChandragupta" <ArtemChandragupta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-software: no explore and search content after update
Date: Fri, 22 Nov 2024 11:04:05 +0000
Message-ID: <358118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358118
X-GitHub-Login: ArtemChandragupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After update, gnome-software does not show flathub content in explore and search sections. Update and installed works well.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Have [this](https://github.com/ArtemChandragupta/NixFlake/blob/main/modules/pkgs/flatpak.nix) in your config
2. Update flake with unstable nixpkgs

## Expected behavior

There should be flathub content

## Screenshots

After I found the issue, I rebuild from my old flake. With it, gnome-software works.
![image](https://github.com/user-attachments/assets/39369a2c-8582-4c05-8ef4-4dabea76b1fe)

![image](https://github.com/user-attachments/assets/c539a9f3-cac4-4ef1-8d84-569084a1ce05)
After update (and reload), flathub is there (cli is also working), but no content displayed

## Additional context

I use flaked setup with nixos-unstable, with Hyprland and gdm.

This is the update content:
```sh
[U*]  #001  NetworkManager-iodine-gnome        1.2.0-unstable-2024-05-12 -> 1.2.0-unstable-2024-11-02
[U.]  #002  aquamarine                         0.4.3 -> 0.4.4
[U.]  #003  boehm-gc                           8.2.6 x2 -> 8.2.8 x2
[U.]  #004  bubblewrap                         0.10.0 -> 0.11.0
[U.]  #005  bundler                            2.5.16 -> 2.5.22
[U*]  #006  cartridges                         2.9.3 -> 2.10.1
[U.]  #007  chafa                              1.14.4 -> 1.14.5
[C.]  #008  cjson                              1.7.18 -> 1.7.18 x2
[U.]  #009  css-grammar                        0.0.0+rev=ccc4e2c -> 0.0.0+rev=6a442a3
[U*]  #010  curl                               8.10.1 x3, 8.10.1-bin x2, 8.10.1-man x2 -> 8.11.0 x3, 8.11.0-bin x2, 8.11.0-man x2
[U.]  #011  data-default                       0.7.1.1, 0.7.1.1-doc -> 0.7.1.2, 0.7.1.2-doc
[U.]  #012  data-default-class                 0.1.2.0, 0.1.2.0-doc -> 0.1.2.2, 0.1.2.2-doc
[U.]  #013  data-default-instances-dlist       0.0.1, 0.0.1-doc -> 0.0.1.2, 0.0.1.2-doc
[U.]  #014  data-default-instances-old-locale  0.0.1, 0.0.1-doc -> 0.0.1.2, 0.0.1.2-doc
[C.]  #015  dav1d                              1.2.1, 1.4.3 x2, 1.4.3-dev -> 1.2.1, 1.5.0 x2, 1.5.0-dev
[U.]  #016  dhcpcd                             10.0.6 -> 10.1.0
[U.]  #017  docker-compose                     2.29.7 -> 2.30.0
[U.]  #018  dotnet-runtime                     8.0.10 -> 8.0.11
[U.]  #019  ethtool                            6.9 -> 6.11
[U.]  #020  expat                              2.6.3 x2, 2.6.3-dev -> 2.6.4 x2, 2.6.4-dev
[U.]  #021  fastfetch                          2.29.0, 2.29.0-man -> 2.30.1, 2.30.1-man
[U.]  #022  firefox                            132.0.1 -> 132.0.2
[U.]  #023  firefox-unwrapped                  132.0.1 -> 132.0.2
[U.]  #024  fzf                                0.56.0 -> 0.56.2
[C.]  #025  gdk-pixbuf-loaders.cache           <none> -> <none> x2
[U.]  #026  gh                                 2.61.0 -> 2.62.0
[U.]  #027  gjs                                1.82.0 -> 1.82.1
[U.]  #028  gnome-control-center               47.0.1 -> 47.1.1
[U.]  #029  gnome-online-accounts              3.52.0 -> 3.52.1
[U.]  #030  gnome-remote-desktop               47.0 -> 47.1
[U.]  #031  gnome-shell                        47.0 -> 47.1
[U*]  #032  gvfs                               1.56.0 x2 -> 1.56.1 x2
[U.]  #033  harfbuzz                           9.0.0 x2 -> 10.0.1 x2
[U.]  #034  harfbuzz-icu                       9.0.0 -> 10.0.1
[D.]  #035  haskell-grammar                    0.0.0+rev=70ea075 -> 0.0.0+rev=2c2fcb2
[U*]  #036  hyprland                           0.44.1, 0.44.1-man -> 0.45.0, 0.45.0-man
[U.]  #037  hyprutils                          0.2.3 -> 0.2.5
[U.]  #038  ibus                               1.5.30 -> 1.5.31
[U.]  #039  imagemagick                        7.1.1-39 -> 7.1.1-40
[U.]  #040  imath                              3.1.11 -> 3.1.12
[U.]  #041  initrd-linux                       6.11.7 -> 6.12
[U.]  #042  javascript-grammar                 0.0.0+rev=a2ef079 -> 0.0.0+rev=108b2d4
[U.]  #043  libarchive                         3.7.6, 3.7.6-lib x2 -> 3.7.7, 3.7.7-lib x2
[U.]  #044  libbpf                             1.4.6 x2 -> 1.4.7 x2
[U.]  #045  libgit2                            1.8.1-lib -> 1.8.4-lib
[U.]  #046  libimobiledevice-glue              1.3.0 -> 1.3.1
[U.]  #047  libjpeg-turbo                      3.0.3 x2, 3.0.3-bin, 3.0.3-man -> 3.0.4 x2, 3.0.4-bin, 3.0.4-man
[U.]  #048  libmpg123                          1.32.7 x2 -> 1.32.8 x2
[U.]  #049  libnvme                            1.10 -> 1.11
[C.]  #050  libogg                             1.3.5 -> 1.3.5 x2
[U.]  #051  libopenmpt                         0.7.10 -> 0.7.11
[U*]  #052  libreoffice                        24.2.5.2, 24.2.5.2-wrapped -> 24.2.7.2, 24.2.7.2-wrapped
[U.]  #053  libssh2                            1.11.0 x2 -> 1.11.1 x2
[U.]  #054  liburing                           2.7 -> 2.8
[U*]  #055  libvirt                            10.5.0 -> 10.9.0
[U.]  #056  libvpx                             1.14.1 x2, 1.14.1-bin -> 1.15.0 x2, 1.15.0-bin
[U.]  #057  libxmlb                            0.3.19-lib -> 0.3.20-lib
[U.]  #058  linux                              6.11.7, 6.11.7-modules, 6.11.7-modules-shrunk -> 6.12, 6.12-modules, 6.12-modules-shrunk
[U.]  #059  linux-firmware                     20241017-zstd -> 20241110-zstd
[U*]  #060  localsend                          1.15.4-unstable-2024-10-26 -> 1.16.1
[U.]  #061  manifold                           2.5.1-unstable-2024-09-15 -> 2.5.1-unstable-2024-11-08
[U.]  #062  mesa                               24.2.5, 24.2.5-drivers -> 24.2.6, 24.2.6-drivers
[U.]  #063  mpg123                             1.32.7 -> 1.32.8
[U.]  #064  mutter                             47.0 -> 47.1
[U.]  #065  nghttp2                            1.63.0-lib x2 -> 1.64.0-lib x2
[U*]  #066  nh                                 3.5.26 -> 3.6.0
[C*]  #067  nix                                2.18.9, 2.18.9-man, 2.24.10, 2.24.10-doc, 2.24.10-man -> 2.24.10, 2.24.10-doc, 2.24.10-man
[D.]  #068  nix-grammar                        0.0.0+rev=1b26cb6 -> 0.0.0+rev=0eca4c5
[U.]  #069  nixos-system-nixos                 24.11.20241109.76612b1 -> 25.05.20241119.23e89b7
[U.]  #070  noto-fonts                         24.3.1 -> 2024.11.01
[U.]  #071  nspr                               4.35 -> 4.36
[U*]  #072  nushell                            0.99.1 -> 0.100.0
[U*]  #073  obsidian                           1.7.5 -> 1.7.6
[C.]  #074  openjdk                            8u422-ga, 8u422-ga-jre, 17.0.12+7, 21.0.4+7 -> 8u432-b06, 8u432-b06-jre, 17.0.13+11, 21.0.5+11
[U.]  #075  openjdk-headless                   21.0.4+7 -> 21.0.5+11
[U.]  #076  openjdk-minimal-jre                17.0.12+7 -> 17.0.13+11
[U*]  #077  openscad-unstable                  2024-10-06 -> 2024-11-10
[U*]  #078  openssh                            9.8p1 -> 9.9p1
[U*]  #079  pipewire                           1.2.5 x2, 1.2.5-doc, 1.2.5-man -> 1.2.6 x2, 1.2.6-doc, 1.2.6-man
[U.]  #080  primitive-extras                   0.10.2, 0.10.2-doc -> 0.10.2.1, 0.10.2.1-doc
[U.]  #081  protobuf                           28.2 -> 28.3
[U.]  #082  publicsuffix-list                  0-unstable-2024-09-10 x2 -> 0-unstable-2024-10-25 x2
[D.]  #083  python-grammar                     0.0.0+rev=7f4b9c2 -> 0.0.0+rev=6d14e44
[U.]  #084  python3.12-anyio                   4.6.0 -> 4.6.2
[U.]  #085  python3.12-ipython                 8.27.0 -> 8.29.0
[U.]  #086  python3.12-libvirt                 10.5.0 -> 10.9.0
[U.]  #087  python3.12-markupsafe              3.0.1 -> 3.0.2
[U.]  #088  python3.12-pillow                  10.4.0 -> 11.0.0
[U.]  #089  python3.12-pynvim                  0.5.1 -> 0.5.2
[U.]  #090  python3.12-scipy                   1.14.0 -> 1.14.1
[C.]  #091  qtbase                             5.15.15, 5.15.15-bin, 6.8.0 -> 5.15.15, 5.15.15-bin, 6.8.0, 6.8.0-only-plugins-qml
[C.]  #092  qtwayland                          5.15.15, 5.15.15-bin, 6.8.0 -> 5.15.15, 5.15.15-bin, 6.8.0, 6.8.0-only-plugins-qml
[U.]  #093  relude                             1.2.1.0, 1.2.1.0-doc -> 1.2.2.0, 1.2.2.0-doc
[U.]  #094  serd                               0.30.16 x2 -> 0.32.2 x2
[U.]  #095  tdb                                1.4.10 -> 1.4.11
[U.]  #096  unix-compat                        0.7.2, 0.7.2-doc -> 0.7.3, 0.7.3-doc
[U.]  #097  vimplugin-indent-blankline.nvim    2024-10-29 -> 2024-11-11
[U.]  #098  vimplugin-lualine.nvim             2024-11-01 -> 2024-11-08
[U.]  #099  vimplugin-nvim-autopairs           2024-10-01 -> 2024-11-17
[U.]  #100  vimplugin-nvim-colorizer.lua       2024-11-05 -> 2024-11-19
[U.]  #101  vimplugin-nvim-lspconfig           2024-11-03 -> 2024-11-17
[U.]  #102  vimplugin-nvim-treesitter          2024-11-05 -> 2024-11-18
[U.]  #103  vimplugin-vimtex                   2024-11-02 -> 2024-11-11
[U*]  #104  wget                               1.24.5 -> 1.25.0
[U.]  #105  wolfssl-all                        5.7.2-lib -> 5.7.4-lib
[U.]  #106  xen                                4.19.0 -> 4.19.0-unstable-2024-11-12
[U*]  #107  xorg-server                        21.1.13 -> 21.1.14
Added packages:
[A.]  #1  initrd-fsinfo  <none>
[A.]  #2  keymap         <none>
[A.]  #3  libraqm        0.10.2
[A.]  #4  librist        0.2.10 x2
[A.]  #5  link-units     <none>
[A.]  #6  mbedtls        3.6.2 x2
[A.]  #7  stage          1-init.sh
[A.]  #8  ttfautohint    1.8.3
Removed packages:
[R.]  #1  go                  1.23.2
[R.]  #2  python3.12-olefile  0.47
```
## Metadata

## Notify maintainers

@bobby285271
@hedning

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358118
