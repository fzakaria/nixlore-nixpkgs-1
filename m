From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken WiFi with current NixOS unstable on MacBook Air
Date: Wed, 09 Jul 2025 18:26:23 +0000
Message-ID: <423858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423858
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've no clue what's causing the issue, that's why I didn't choose a specific package or module.

Using current unstable via channels.

It looks like this is not related to the kernel, as I've setup the following which doesn't break it with older unstable version:
```
let
  specific = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "9807714d6944a957c2e036f84b0ff8caf9930bc0";
    sha256 = "LwWRsENAZJKUdD3SpLluwDmdXY9F45ZEgCb0X+xgOL0=";
  }) {
    config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "broadcom-sta"
      "facetimehd-firmware"
    ];
  };
in {
  boot = {
    kernelPackages = specific.linuxKernel.packages.linux_6_12;
    kernelModules = [ "kvm-intel" "wl" ];
    extraModulePackages = [ config.boot.kernelPackages.broadcom_sta ];
  };
```
The following is the `nvd diff` output when upgrading the system while keeping the above kernel:
```
<<< /nix/var/nix/profiles/system-47-link
>>> /nix/var/nix/profiles/system
Version changes:
[U.]  #001  SPIRV-LLVM-Translator    15.0.11 -> 15.0.13
[U*]  #002  bind                     9.20.9-host, 9.20.9-lib, 9.20.9-man -> 9.20.10-host, 9.20.10-lib, 9.20.10-man
[U*]  #003  blueman                  2.4.4 -> 2.4.6
[U*]  #004  curl                     8.13.0 x2, 8.13.0-bin, 8.13.0-man -> 8.14.1 x2, 8.14.1-bin, 8.14.1-man
[U.]  #005  elfutils                 0.192 x2 -> 0.193 x2
[U.]  #006  ell                      0.76 x2 -> 0.77 x2
[D.]  #007  file                     5.46 x2 -> 5.45 x2
[U*]  #008  fontconfig               2.16.0 x2, 2.16.0-bin, 2.16.0-lib x2 -> 2.16.2 x2, 2.16.2-bin, 2.16.2-lib x2
[C*]  #009  fuse                     2.9.9, 2.9.9-bin, 2.9.9-man, 3.16.2, 3.16.2-bin, 3.16.2-man -> 2.9.9, 2.9.9-bin, 2.9.9-man, 3.17.2, 3.17.2-bin, 3.17.2-man
[U.]  #010  gcc                      14.2.1.20250322, 14.2.1.20250322-lib x2, 14.2.1.20250322-libgcc x2 -> 14.3.0, 14.3.0-lib x2, 14.3.0-libgcc x2
[U.]  #011  glib                     2.84.1 x2, 2.84.1-bin, 2.84.1-dev -> 2.84.2 x2, 2.84.2-bin, 2.84.2-dev
[U.]  #012  gnome-online-accounts    3.54.2 -> 3.54.3
[U*]  #013  gnugrep                  3.11 x2 -> 3.12 x2
[U.]  #014  gpgme                    1.24.2 -> 1.24.3
[U.]  #015  hwdata                   0.393 x2 -> 0.396 x2
[U.]  #016  iana-etc                 20250108 -> 20250505
[U.]  #017  intel-compute-runtime    25.18.33578.6 -> 25.22.33944.8
[U.]  #018  intel-gmmlib             22.7.2 x2 -> 22.7.3 x2
[U.]  #019  intel-graphics-compiler  2.10.8 -> 2.12.5
[U*]  #020  iputils                  20240905 -> 20250605
[U.]  #021  jq                       1.7.1, 1.7.1-bin -> 1.8.0, 1.8.0-bin
[U*]  #022  kexec-tools              2.0.29 x2 -> 2.0.31 x2
[U.]  #023  kwindowsystem            6.14.0 -> 6.15.0
[U.]  #024  libadwaita               1.7.2 -> 1.7.3
[U.]  #025  libarchive               3.7.8-lib x2 -> 3.8.0-lib x2
[U.]  #026  libavif                  1.2.1 -> 1.3.0
[U.]  #027  libbpf                   1.5.0 x2 -> 1.5.1 x2
[U.]  #028  libdeflate               1.23 x2 -> 1.24 x2
[U.]  #029  libfido2                 1.15.0 x2 -> 1.16.0 x2
[U.]  #030  libgit2                  1.9.0-lib -> 1.9.1-lib
[U.]  #031  libheif                  1.19.7 -> 1.19.8
[U.]  #032  libidn                   1.42 -> 1.43
[U.]  #033  libimobiledevice-glue    1.3.1 -> 1.3.2
[U.]  #034  libjpeg-turbo            3.0.4 x2, 3.0.4-bin -> 3.1.0 x2, 3.1.0-bin
[U.]  #035  libndctl                 81, 81-man -> 82, 82-man
[U.]  #036  libpng-apng              1.6.46 x2 -> 1.6.47 x2
[U.]  #037  libraw                   0.21.3-lib -> 0.21.4-lib
[U*]  #038  libressl                 4.0.0, 4.0.0-man, 4.0.0-nc -> 4.1.0, 4.1.0-man, 4.1.0-nc
[U.]  #039  libunwind                1.8.1 x2 -> 1.8.2 x2
[U.]  #040  liburing                 2.9 -> 2.11
[U.]  #041  libusb                   1.0.28 x2 -> 1.0.29 x2
[U.]  #042  libusbmuxd               2.1.0 -> 2.1.1
[U.]  #043  libuv                    1.50.0 x2 -> 1.51.0 x2
[U.]  #044  libwacom                 2.15.0 -> 2.16.1
[U.]  #045  libxkbcommon             1.8.1 -> 1.10.0
[U.]  #046  libxml2                  2.13.8 x2 -> 2.14.3 x2
[U.]  #047  libzip                   1.11.3 -> 1.11.4
[U.]  #048  linux-firmware           20250509-zstd -> 20250627-zstd
[U.]  #049  linux-headers            6.12.7 -> 6.14.7
[U.]  #050  linux-headers-static     6.12.7 -> 6.14.7
[U.]  #051  llhttp                   9.2.1 -> 9.3.0
[U.]  #052  lm-sensors               3.6.0 x2 -> 3.6.2 x2
[U*]  #053  lvm2                     2.03.31, 2.03.31-bin, 2.03.31-lib x2, 2.03.31-man -> 2.03.32, 2.03.32-bin, 2.03.32-lib x2, 2.03.32-man
[U*]  #054  man-db                   2.13.0 -> 2.13.1
[U.]  #055  mcpp                     2.7.2.1 -> 2.7.2.2
[U.]  #056  mesa                     25.1.2 x2 -> 25.1.5 x2
[U.]  #057  mesa-libgbm              25.0.1 x2 -> 25.1.0 x2
[U*]  #058  mkpasswd                 5.6.1 -> 5.6.2
[U.]  #059  mpdecimal                4.0.0 x2 -> 4.0.1 x2
[U*]  #060  mtools                   4.0.48 -> 4.0.49
[U*]  #061  nano                     8.4 -> 8.5
[U*]  #062  nix                      2.28.3, 2.28.3-man -> 2.28.4, 2.28.4-man
[U.]  #063  nixos-system-hikari      25.11pre811950.3e3afe5174c5 -> 25.11pre826938.9807714d6944
[U.]  #064  noto-fonts-color-emoji   2.047 -> 2.048
[U*]  #065  patch                    2.7.6 -> 2.8
[C*]  #066  perl                     5.40.0, 5.40.0-env x5, 5.40.0-man -> 5.40.0, 5.40.0-env x4, 5.40.0-man
[U.]  #067  perl5.40.0-IO-Tty        1.17 -> 1.20
[U.]  #068  php                      8.4.8 -> 8.4.10
[U.]  #069  php-bcmath               8.4.8 -> 8.4.10
[U.]  #070  php-calendar             8.4.8 -> 8.4.10
[U.]  #071  php-ctype                8.4.8 -> 8.4.10
[U.]  #072  php-curl                 8.4.8 -> 8.4.10
[U.]  #073  php-dom                  8.4.8 -> 8.4.10
[U.]  #074  php-exif                 8.4.8 -> 8.4.10
[U.]  #075  php-extra-init           8.4.8.ini -> 8.4.10.ini
[U.]  #076  php-fileinfo             8.4.8 -> 8.4.10
[U.]  #077  php-filter               8.4.8 -> 8.4.10
[U.]  #078  php-ftp                  8.4.8 -> 8.4.10
[U.]  #079  php-gd                   8.4.8 -> 8.4.10
[U.]  #080  php-gettext              8.4.8 -> 8.4.10
[U.]  #081  php-gmp                  8.4.8 -> 8.4.10
[U.]  #082  php-iconv                8.4.8 -> 8.4.10
[U.]  #083  php-intl                 8.4.8 -> 8.4.10
[U.]  #084  php-ldap                 8.4.8 -> 8.4.10
[U.]  #085  php-mbstring             8.4.8 -> 8.4.10
[U.]  #086  php-mysqli               8.4.8 -> 8.4.10
[U.]  #087  php-mysqlnd              8.4.8 -> 8.4.10
[U.]  #088  php-opcache              8.4.8 -> 8.4.10
[U.]  #089  php-openssl              8.4.8 -> 8.4.10
[U.]  #090  php-pcntl                8.4.8 -> 8.4.10
[U.]  #091  php-pdo                  8.4.8 -> 8.4.10
[U.]  #092  php-pdo_mysql            8.4.8 -> 8.4.10
[U.]  #093  php-pdo_odbc             8.4.8 -> 8.4.10
[U.]  #094  php-pdo_pgsql            8.4.8 -> 8.4.10
[U.]  #095  php-pdo_sqlite           8.4.8 -> 8.4.10
[U.]  #096  php-pgsql                8.4.8 -> 8.4.10
[U.]  #097  php-posix                8.4.8 -> 8.4.10
[U.]  #098  php-readline             8.4.8 -> 8.4.10
[U.]  #099  php-session              8.4.8 -> 8.4.10
[U.]  #100  php-simplexml            8.4.8 -> 8.4.10
[U.]  #101  php-soap                 8.4.8 -> 8.4.10
[U.]  #102  php-sockets              8.4.8 -> 8.4.10
[U.]  #103  php-sodium               8.4.8 -> 8.4.10
[U.]  #104  php-sqlite3              8.4.8 -> 8.4.10
[U.]  #105  php-sysvsem              8.4.8 -> 8.4.10
[U.]  #106  php-tokenizer            8.4.8 -> 8.4.10
[U.]  #107  php-with-extensions      8.4.8 -> 8.4.10
[U.]  #108  php-xdebug               3.4.3 -> 3.4.4
[U.]  #109  php-xmlreader            8.4.8 -> 8.4.10
[U.]  #110  php-xmlwriter            8.4.8 -> 8.4.10
[U.]  #111  php-zip                  8.4.8 -> 8.4.10
[U.]  #112  php-zlib                 8.4.8 -> 8.4.10
[U*]  #113  pipewire                 1.4.2 x2, 1.4.2-man -> 1.4.5 x2, 1.4.5-man
[U.]  #114  pixman                   0.44.2 x2 -> 0.46.0 x2
[U.]  #115  python3                  3.12.10 x3, 3.12.10-env -> 3.13.4 x3, 3.13.4-env
[U.]  #116  s2n-tls                  1.5.17 -> 1.5.20
[U.]  #117  sdl3                     3.2.12-lib -> 3.2.16-lib
[U.]  #118  sof-firmware             2025.01.1-zstd -> 2025.05-zstd
[U.]  #119  sqlite                   3.48.0 x2 -> 3.50.1 x2
[U*]  #120  sudo                     1.9.16p2 -> 1.9.17p1
[U.]  #121  svt-av1                  2.3.0 x2 -> 3.0.2 x2
[C*]  #122  systemd                  <none>, 257.5 x2, 257.5-man -> <none>, 257.6 x2, 257.6-man
[U.]  #123  systemd-minimal          257.5 x2 -> 257.6 x2
[U.]  #124  systemd-minimal-libs     257.5 x2 -> 257.6 x2
[U.]  #125  tbb                      2021.11.0, 2021.11.0-dev -> 2021.12.0
[U.]  #126  tevent                   0.16.2 -> 0.17.0
[U.]  #127  thin-provisioning-tools  1.1.0 -> 1.2.0
[U*]  #128  vim                      9.1.1336, 9.1.1336-xxd -> 9.1.1401, 9.1.1401-xxd
[U.]  #129  vpl-gpu-rt               25.2.3 -> 25.2.5
[U.]  #130  vpnc-unstable            2024-12-20 -> 2025-06-16
[U.]  #131  x86_energy_perf_policy   6.12.32 -> 6.12.36
[U.]  #132  xfsprogs                 6.13.0, 6.13.0-bin -> 6.15.0, 6.15.0-bin
[U.]  #133  xgcc                     14.2.1.20250322-libgcc x2 -> 14.3.0-libgcc x2
[U*]  #134  xterm                    397 -> 399
Selection state changes:
[C-]  #1  cups       2.4.11, 2.4.11-lib
[C-]  #2  net-tools  2.10
Added packages:
[A.]  #01  etc-gai.conf          <none>
[A+]  #02  hostname-debian       3.25, 3.25-man
[A.]  #03  i3lock-color.pam      <none>
[A+]  #04  nixos-rebuild-ng      0.0.0
[A.]  #05  python3.13-dnspython  2.7.0
[A.]  #06  python3.13-libevdev   0.11
[A.]  #07  python3.13-markdown   3.8
[A.]  #08  python3.13-packaging  25.0
[A.]  #09  python3.13-pycairo    1.27.0
[A.]  #10  python3.13-pygobject  3.50.0
[A.]  #11  python3.13-pyudev     0.24.3
[A.]  #12  python3.13-pyxdg      0.28
[A.]  #13  python3.13-six        1.17.0
[A.]  #14  unit-user.slice       <none>
Removed packages:
[R-]  #01  NetworkManager-fortisslvpn-gnome  1.4.0
[R-]  #02  NetworkManager-iodine-gnome       1.2.0-unstable-2024-11-02
[R-]  #03  NetworkManager-l2tp-gnome         1.20.20
[R-]  #04  NetworkManager-openconnect        1.2.10
[R-]  #05  NetworkManager-openvpn            1.12.0
[R-]  #06  NetworkManager-sstp-gnome         1.3.2
[R.]  #07  aspell                            0.60.8.1
[R-]  #08  command-not-found                 <none>
[R.]  #09  enchant                           2.6.9
[R.]  #10  harfbuzz-icu                      10.2.0
[R.]  #11  hfst-ospell                       0.5.4
[R.]  #12  hidapi                            0.14.0
[R.]  #13  hspell                            1.4
[R.]  #14  hunspell                          1.7.2
[R.]  #15  hyphen                            2.8.8
[R.]  #16  iodine                            0.8.0
[R.]  #17  lcevcdec                          3.3.5-lib
[R.]  #18  libbacktrace                      0-unstable-2024-03-02
[R.]  #19  libmanette                        0.2.12
[R.]  #20  libvoikko                         4.3.2
[R-]  #21  nixos-rebuild                     <none>
[R.]  #22  nuspell                           5.1.6-lib
[R.]  #23  openconnect                       9.12
[R.]  #24  openfortivpn                      1.23.1
[R.]  #25  openvpn                           2.6.14
[R.]  #26  perl5.40.0-DBD-SQLite             1.74
[R.]  #27  perl5.40.0-String-ShellQuote      1.04
[R.]  #28  python3.12-dnspython              2.7.0
[R.]  #29  python3.12-libevdev               0.11
[R.]  #30  python3.12-markdown               3.7
[R.]  #31  python3.12-packaging              24.2
[R.]  #32  python3.12-pycairo                1.27.0
[R.]  #33  python3.12-pygobject              3.50.0
[R.]  #34  python3.12-pyudev                 0.24.3
[R.]  #35  python3.12-pyxdg                  0.28
[R.]  #36  python3.12-six                    1.17.0
[R.]  #37  sstp-client-unstable              2023-03-25
[R.]  #38  stoken                            0.93
[R.]  #39  strongswan                        5.9.14
[R.]  #40  unit-user-.slice                  <none>
[R.]  #41  webkitgtk                         2.48.3+abi=4.1
[R.]  #42  woff2                             1.0.2-lib
[R.]  #43  xl2tpd                            1.3.19
```
NetworkManager Applet will just show "No network devices".

https://discourse.nixos.org/t/no-more-wifi-devices-on-macbook-air/66467 provides some more insights.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423858
