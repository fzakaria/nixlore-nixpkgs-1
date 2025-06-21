From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ciscoPacketTracer8: failed to build due to `auto-patchelf` not finding `libxml2`
Date: Sat, 21 Jun 2025 17:10:39 +0000
Message-ID: <418802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418802
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The package `ciscoPacketTracer8` is failing to build because the utility `auto-patchelf` cannot find `libxml2.so.2`

### Steps to reproduce

1. Have `ciscoPacketTracer8` as a package to install
2. Try to update the system to the current unstable commit
3. The update fails due to a build failure in `ciscoPacketTracer8-unwrapped`

### Expected behaviour

It should be able to build

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/7x2s5cvzcdm09ph84ksj4p0v8qmg307g-ciscoPacketTracer8-unwrapped.drv' failed with exit code 1;
       last 25 log lines:
       > searching for dependencies of /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin/platforms/libqxcb.so
       >     libQt5XcbQpa.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libQt5Gui.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libQt5Core.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > setting RPATH to: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > searching for dependencies of /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin/sqldrivers/libqsqlite.so
       >     libQt5Sql.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libQt5Core.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > setting RPATH to: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > searching for dependencies of /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin/xcbglintegrations/libqxcb-glx-integration.so
       >     libQt5XcbQpa.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libQt5Gui.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libQt5Core.so.5 -> found: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin
       >     libGL.so.1 -> found: /nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib
       >     libxcb-glx.so.0 -> found: /nix/store/y0xjhcjn6jrzs308l7pi79y1074qzl8p-libxcb-1.17.0/lib
       >     libxcb.so.1 -> found: /nix/store/y0xjhcjn6jrzs308l7pi79y1074qzl8p-libxcb-1.17.0/lib
       >     libX11.so.6 -> found: /nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > setting RPATH to: /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin:/nix/store/3cic5m22knb2y20fb90y0l0r8sw41mdk-libglvnd-1.7.0/lib:/nix/store/y0xjhcjn6jrzs308l7pi79y1074qzl8p-libxcb-1.17.0/lib:/nix/store/26c0x3gh2g5dpczvjxgjzn0mc22zxpjz-libX11-1.8.12/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       > auto-patchelf: 1 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/fv0873n6vy27gh6mym17jdy68h373sfr-ciscoPacketTracer8-unwrapped/opt/pt/bin/libQt5WebEngineCore.so.5
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

The full log is too big for GitHub, so I've pasted the error it gave on the build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@gepbird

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418802
