From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Wed, 30 Apr 2025 00:30:42 +0000
Message-ID: <397036.c2840526924@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2840526924
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll gladly merge changes which reduce the default closure size without impeding the Zoom functionality. If you don't use `xdg-desktop` integration, one fast closure reduction is to override with `xdgDesktopPortalSupport = false`.

Thank you!
This way is better )
```
    (pkgs.zoom-us.override { xdgDesktopPortalSupport = false; }) # zoom-us # zoom.us video conferencing application
```
```
<<< /run/booted-system
>>> /run/current-system
Version changes:
[U*]  #01  fastfetch                2.41.0, 2.41.0-man -> 2.42.0, 2.42.0-man
[C.]  #02  fix-qt-builtin-paths.sh  <none> -> <none> x2
[C.]  #03  fix-qt-module-paths.sh   <none> -> <none> x2
[C.]  #04  gcc                      14.2.1.20250322, 14.2.1.20250322-lib, 14.2.1.20250322-libgcc -> 14.2.1.20250322, 14.2.1.20250322-lib, 14.2.1.20250322-libgcc, 14.2.1.20250322-man
[C.]  #05  libxcb                   1.17.0, 1.17.0-dev -> 1.17.0, 1.17.0-dev, 1.17.0-man
[U.]  #06  nixos-system-a7          25.05.20250429.8068b83 -> 25.05.20250430.ac95911
[C.]  #07  nss                      3.101.2 -> 3.101.2, 3.101.2-man
[C.]  #08  qtbase                   5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev, 6.9.0-only-plugins-qml -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev, 6.9.0-only-plugins-qml
[C.]  #09  qtdeclarative            5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev
[C*]  #10  qtsvg                    5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev
[C.]  #11  wayland                  1.23.1, 1.23.1-dev -> 1.23.1, 1.23.1-dev, 1.23.1-man
[U*]  #12  zoom                     6.3.11.7212 -> 6.4.6.1370 x2, 6.4.6.1370-bwrap, 6.4.6.1370-fhsenv-profile, 6.4.6.1370-fhsenv-rootfs, 6.4.6.1370-init
Added packages:
[A+]  #1  etcd             3.5.19
[A.]  #2  etcdctl          3.5.19
[A.]  #3  etcdserver       3.5.19
[A.]  #4  etcdutl          3.5.19
[A.]  #5  qt3d             5.15.16, 5.15.16-bin
[A.]  #6  qtgamepad        5.15.16, 5.15.16-bin
[A.]  #7  qtlottie         5.15.16
[A.]  #8  qtremoteobjects  5.15.16
[A.]  #9  qtxmlpatterns    5.15.16
Closure size: 2473 -> 2498 (126 paths added, 101 paths removed, delta +25, disk usage +155.1MiB).
```
