From: "vincent-thomas" <vincent-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-desktop-portal-1.18.4
Date: Sun, 24 Nov 2024 16:42:22 +0000
Message-ID: <358762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358762
X-GitHub-Login: vincent-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *xdg-desktop-portal-1.18.4*

## Build log

Build Log
```
error: builder for '/nix/store/g1rx3lcqijr4sn4233klhwxwmfdxsrpn-xdg-desktop-portal-1.18.4.drv' failed with exit code 8;
       last 25 log lines:
       > 24/28 xdg-desktop-portal:pytest / pytest test_clipboard               OK               6.27s
       > 25/28 xdg-desktop-portal:pytest / pytest test_email                   OK              10.20s
       > 26/28 xdg-desktop-portal:pytest / pytest test_inputcapture            OK              10.20s
       > 27/28 xdg-desktop-portal:pytest / pytest test_remotedesktop           OK              12.10s
       > 28/28 xdg-desktop-portal:pytest / pytest test_globalshortcuts         OK              18.99s
       >
       > Summary of Failures:
       >
       >  3/28 xdg-desktop-portal:portals / test-portals-account       TIMEOUT         31.95s   killed by signal 15 SIGTERM
       >  5/28 xdg-desktop-portal:portals / test-portals-camera        TIMEOUT         32.51s   7 subtests passed
       >  8/28 xdg-desktop-portal:portals / test-portals-inhibit       TIMEOUT         30.51s   killed by signal 15 SIGTERM
       > 11/28 xdg-desktop-portal:portals / test-portals-openfile      TIMEOUT         30.09s   killed by signal 15 SIGTERM
       > 12/28 xdg-desktop-portal:portals / test-portals-openuri       TIMEOUT         30.32s   killed by signal 15 SIGTERM
       > 14/28 xdg-desktop-portal:portals / test-portals-print         TIMEOUT         32.51s   3 subtests passed
       > 18/28 xdg-desktop-portal:portals / test-portals-wallpaper     TIMEOUT         32.51s   4 subtests passed
       > 20/28 xdg-desktop-portal:portals / limited-portals-savefile   TIMEOUT         31.33s   killed by signal 15 SIGTERM
       >
       > Ok:                 19
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            1
       > Timeout:            8
       >
       > Full log written to /build/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/g1rx3lcqijr4sn4233klhwxwmfdxsrpn-xdg-desktop-portal-1.18.4.drv'.
error: 1 dependencies of derivation '/nix/store/a5xqi85x8x5g3p0xlh5h4w1binbm1piy-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jgmv09824d7f35fpir287fsfn9355hfm-system-path.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-nvidia-x11-560.35.03-6.6.63.drv-4/build/NVIDIA-Linux-x86_64-560.35.03/kernel"': Directory not empty
error: 1 dependencies of derivation '/nix/store/qivk22clbk0r5afj153iy385wzycid5x-nixos-system-vt-pc-25.05.20241119.23e89b7.drv' failed to build

# segments in the .drv file


[12/28] 🌔 xdg-desktop-portal:portals / test-portals-openuri                           0/ 30s^M[12/28] 🌕 xdg-desktop-portal:portals / test-portals-openuri                           0/ 30s   1 subtests passed^M[12/28] 🌖 xdg-desktop-portal:portals / test-portals-openuri                           1/ 30s   1 subtests passed^M[12/28] 🌗 xdg->
12/28 xdg-desktop-portal:portals / test-portals-openuri               TIMEOUT         30.32s   killed by signal 15 SIGTERM
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 XDP_UNINSTALLED=1 MESON_TEST_ITERATION=1 XDG_DATA_DIRS=/build/source/build/tests/share XDG_CURRENT_DESKTOP=test G_DEBUG=gc-friendly MALLOC_PERTURB_=122 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_TEST_SRCDIR=/build/source/tests G_TEST_>
 ✀




[13/28] 🌓 xdg-desktop-portal:portals / test-portals-prepareprint                      0/ 30s^M[13/28] 🌔 xdg-desktop-portal:portals / test-portals-prepareprint                      0/ 30s   1 subtests passed^M[13/28] 🌕 xdg-desktop-portal:portals / test-portals-prepareprint                      1/ 30s   1 subtests passed^M[13/28] 🌖 xdg->
[14/28] 🌕 xdg-desktop-portal:portals / test-portals-print                             0/ 30s^M[14/28] 🌖 xdg-desktop-portal:portals / test-portals-print                             0/ 30s   2 subtests passed^M[14/28] 🌗 xdg-desktop-portal:portals / test-portals-print                             1/ 30s   2 subtests passed^M[14/28] 🌘 xdg->
14/28 xdg-desktop-portal:portals / test-portals-print                 TIMEOUT         32.51s   3 subtests passed
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 XDP_UNINSTALLED=1 MESON_TEST_ITERATION=1 XDG_DATA_DIRS=/build/source/build/tests/share XDG_CURRENT_DESKTOP=test G_DEBUG=gc-friendly ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/sour>
 ✀



[15/28] 🌗 xdg-desktop-portal:portals / test-portals-savefile                          0/ 30s^M[15/28] 🌘 xdg-desktop-portal:portals / test-portals-savefile                          0/ 30s   1 subtests passed^M[15/28] 🌑 xdg-desktop-portal:portals / test-portals-savefile                          1/ 30s   1 subtests passed^M[15/28] 🌒 xdg->
[16/28] 🌒 xdg-desktop-portal:portals / test-portals-screenshot                        0/ 30s^M[16/28] 🌓 xdg-desktop-portal:portals / test-portals-screenshot                        0/ 30s   2 subtests passed^M[16/28] 🌔 xdg-desktop-portal:portals / test-portals-screenshot                        1/ 30s   2 subtests passed^M[16/28] 🌕 xdg->
[17/28] 🌖 xdg-desktop-portal:portals / test-portals-trash                             0/ 30s^M[17/28] 🌗 xdg-desktop-portal:portals / test-portals-trash                             0/ 30s   2 subtests passed^M17/28 xdg-desktop-portal:portals / test-portals-trash                 OK               1.04s   2 subtests passed
[18/28] 🌘 xdg-desktop-portal:portals / test-portals-wallpaper                         0/ 30s^M[18/28] 🌑 xdg-desktop-portal:portals / test-portals-wallpaper                         0/ 30s   1 subtests passed^M[18/28] 🌒 xdg-desktop-portal:portals / test-portals-wallpaper                         1/ 30s   1 subtests passed^M[18/28] 🌓 xdg->
18/28 xdg-desktop-portal:portals / test-portals-wallpaper             TIMEOUT         32.51s   4 subtests passed
>>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 XDP_UNINSTALLED=1 MESON_TEST_ITERATION=1 XDG_DATA_DIRS=/build/source/build/tests/share XDG_CURRENT_DESKTOP=test MALLOC_PERTURB_=184 G_DEBUG=gc-friendly ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 G_TEST_SRCDIR=/build/source/tests G_TEST_>
 ✀

```
## Additional context

I think its a package that comes with hyprland, hyprland config:
```nix
  programs.hyprland = {
    enable = true;
    portalPackage = pkgs.xdg-desktop-portal-hyprland;
    package = pkgs.hyprland;
  };

```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
## Notify maintainers
@jtojnar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358762
