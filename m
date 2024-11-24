From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orca-slicer 2.2.0 build fails on master due to missing webkit2gtk-4.1
Date: Sun, 24 Nov 2024 10:57:11 +0000
Message-ID: <358666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358666
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Currently, orca-slicer build fails on master:
```console
error: builder for '/nix/store/1q4nrwy5zr4xkpyaxkg88jnw1kmfyhib-orca-slicer-2.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > -- Looking for XOpenDisplay in /nix/store/qrj5f1mb08k5jg7y9ikzb1njli0gvmxz-libX11-1.8.10/lib/libX11.so;/nix/store/hpd1dss7lmrywlr37vncyzbhzp6rgri5-libXext-1.3.6/lib/libXext.so
       > -- Looking for XOpenDisplay in /nix/store/qrj5f1mb08k5jg7y9ikzb1njli0gvmxz-libX11-1.8.10/lib/libX11.so;/nix/store/hpd1dss7lmrywlr37vncyzbhzp6rgri5-libXext-1.3.6/lib/libXext.so - found
       > -- Looking for gethostbyname
       > -- Looking for gethostbyname - found
       > -- Looking for connect
       > -- Looking for connect - found
       > -- Looking for remove
       > -- Looking for remove - found
       > -- Looking for shmat
       > -- Looking for shmat - found
       > -- Looking for IceConnectionNumber in ICE
       > -- Looking for IceConnectionNumber in ICE - found
       > -- Checking for module 'webkit2gtk-4.1'
       > --   No package 'webkit2gtk-4.1' found
       > CMake Error at /nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:645 (message):
       >   The following required packages were not found:
       >
       >    - webkit2gtk-4.1
       >
       > Call Stack (most recent call first):
       >   /nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
       >   src/slic3r/CMakeLists.txt:666 (pkg_check_modules)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/1q4nrwy5zr4xkpyaxkg88jnw1kmfyhib-orca-slicer-2.2.0.drv'.
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. use master branch as your nixpkgs input
2. add `orca-slicer` to your packages
3. `nixos-rebuild`

## Expected behavior

I expect the build to succeed.

## Screenshots

N/A

## Additional context

No additional context.

## Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20241124.30abd65`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```
## Notify maintainers

@zhaofengli
@ovlach
@pinpox

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358666
