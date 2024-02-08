From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libva-vdpau-driver
Date: Thu, 08 Feb 2024 13:43:58 +0000
Message-ID: <287250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287250
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *libva-vdpau-driver* for OpenGL with NixOS options:
```
  hardware.opengl = {
      enable = true;
      driSupport = true;
      driSupport32Bit = true;
      #extraPackages = with pkgs; [ libva-utils ];
    };
```
### Build log
```
libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch>   0  8609    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch> curl: (22) The requested URL returned error: 404
libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch> error: cannot download libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch from any mirror
error: builder for '/nix/store/fiyxnmv5xm7yamg61ajwhmiqcj6zc1fc-libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://gitweb.gentoo.org/repo/gentoo.git/plain/x11-libs/libva-vdpau-driver/files/libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0  8609    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch from any mirror
       For full logs, run 'nix log /nix/store/fiyxnmv5xm7yamg61ajwhmiqcj6zc1fc-libva-vdpau-driver-0.7.4-include-linux-videodev2.h.patch.drv'.
error: 1 dependencies of derivation '/nix/store/pxmrzkr27f3lrv08fcxlvk2l01h2dpdl-libva-vdpau-driver-0.7.4.drv' failed to build
linux-6.7.2.tar.xz> building '/nix/store/k503yx5dfpjd8425hhrdd84ysg6k0c8y-linux-6.7.2.tar.xz.drv'
error: 1 dependencies of derivation '/nix/store/xkcrv5v3l6pry3aza8fs1q5qjizc13nf-opengl-drivers.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9qcvb5y8g5yjqm41s5f5a1n11n034dkk-steam-run-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9i7mxg97r29vx4xj8bfxyyr6pd035k5-steam-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zrbyiz9mi4yr4nl81ahd8cfdp9q4zj8g-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6sfa5kn8l7arqdxwy7b28vw6ad2w07ap-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v9qs3r44cd4dxgbyqz3w2rmgnxlxj2rz-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jmmxb2llhrq7ck9bkhvy2569hvg8bs76-steam-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8csbh5mjxgbdf893x0ag010jxf1m3wgf-steam-run-bwrap.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n0j4h85sk2psvk28f94gybvqrkrjnz2b-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n3wfnim0k9n3r7skm5n2ysj109yi1p2l-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yfk236gcffx91lj7hb0qcwp9ff86i1kd-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/361n2ppy28qdjgfmaiic172vn510xrd9-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z6izyban0y7yg48aaw6ja2c63004i8np-nixos-system-ryzennova-24.05.20240128.1d3e2a9.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/rqdf3gfjq8zh488msnv62h03kkzr308q-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287250
