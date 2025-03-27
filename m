From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixpkgs/master krdp after changes to freerdp
Date: Thu, 27 Mar 2025 10:57:08 +0000
Message-ID: <393684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393684
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Master

### Steps to reproduce

After one of this commits
388815b181e297e1ad42d4c302e7808460b4305e
c892f85e78098d835a52bb219bd22993241bc503
dff5452805e81382647bae45c41767f1b6b7b1f9



### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
building '/nix/store/aiyghx3x9hhn8pxgx13k97qy8f4kzbam-krdp-6.3.3.drv'...
note: keeping build directory '/tmp/nix-build-krdp-6.3.3.drv-4/build'
error: builder for '/nix/store/aiyghx3x9hhn8pxgx13k97qy8f4kzbam-krdp-6.3.3.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found Wayland_Server: /nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-server.so (found version "1.23.1")
       > -- Found Wayland_Cursor: /nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-cursor.so (found version "1.23.1")
       > -- Found Wayland_Egl: /nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-egl.so (found version "18.1.0")
       > -- Found Wayland: /nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-client.so;/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-server.so;/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-cursor.so;/nix/store/yd4670avwzw2fpfgfdwdkbj97n3jcgms-wayland-1.23.1/lib/libwayland-egl.so (found suitable version "1.23.1", minimum required is "1.15")
       > -- Found WaylandScanner: /nix/store/q431q3lzh605m6i38gbs2q26aj5g6bhm-wayland-scanner-1.23.1-bin/bin/wayland-scanner
       > -- Found KF6Config: /nix/store/sr5xxliwfgx0fk3k5xlhy6m6xvkb1590-kconfig-6.12.0-dev/lib/cmake/KF6Config/KF6ConfigConfig.cmake (found version "6.12.0")
       > -- Found KF6DBusAddons: /nix/store/494njmmhxdvi02lsbl1hgfh3virq86if-kdbusaddons-6.12.0-dev/lib/cmake/KF6DBusAddons/KF6DBusAddonsConfig.cmake (found version "6.12.0")
       > -- Found KF6KCMUtils: /nix/store/imn03dyf0ic9kcvhn4fazp5grg7za0dn-kcmutils-6.12.0-dev/lib/cmake/KF6KCMUtils/KF6KCMUtilsConfig.cmake (found version "6.12.0")
       > -- Found Gettext: /nix/store/mhmgm739aagj4x7hr6ag2wjmxhmpy8mf-gettext-0.22.5/bin/msgmerge (found version "0.22.5")
       > -- Found KF6I18n: /nix/store/0mfjfjvjz971rykg8syq265hrqi2vqdx-ki18n-6.12.0-dev/lib/cmake/KF6I18n/KF6I18nConfig.cmake (found version "6.12.0")
       > -- Found KF6CoreAddons: /nix/store/053s38pdb6k8bl4zbirwwkl8dav26nqj-kcoreaddons-6.12.0-dev/lib/cmake/KF6CoreAddons/KF6CoreAddonsConfig.cmake (found version "6.12.0")
       > -- Found KF6StatusNotifierItem: /nix/store/rxa86iw0hs4s3czifa4rb7w51r850a20-kstatusnotifieritem-6.12.0-dev/lib/cmake/KF6StatusNotifierItem/KF6StatusNotifierItemConfig.cmake (found version "6.12.0")
       > -- Found KF6Crash: /nix/store/hns32qlipd0c9v9zxjn4r5a8pabsspw2-kcrash-6.12.0-dev/lib/cmake/KF6Crash/KF6CrashConfig.cmake (found version "6.12.0")
       > -- Found KF6: success (found suitable version "6.12.0", minimum required is "6.10.0") found components: Config DBusAddons KCMUtils I18n CoreAddons StatusNotifierItem Crash
       > CMake Error at CMakeLists.txt:41 (find_package):
       >   Could not find a configuration file for package "FreeRDP" that is
       >   compatible with requested version "2.10".
       >
       >   The following configuration files were considered but not accepted:
       >
       >     /nix/store/3drpa1g5nncgbjc4rr5yj5y8dz679d52-freerdp-3.14.0/lib/cmake/FreeRDP3/FreeRDPConfig.cmake, version: 3.14.0
       >
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/aiyghx3x9hhn8pxgx13k97qy8f4kzbam-krdp-6.3.3.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.8, NixOS, 25.05 (Warbler), 25.05.20250327.0d3ab31`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/s2z6j838jasqwbbvaxwfppgrar6dxcbx-source`

### Notify maintainers

@alyssais @LordGrimmauld @peterhoeg @K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393684
