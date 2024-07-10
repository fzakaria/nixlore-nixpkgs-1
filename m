From: "jonasfeld" <jonasfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fprintd
Date: Wed, 10 Jul 2024 11:45:40 +0000
Message-ID: <326105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326105
X-GitHub-Login: jonasfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nixos with `services.fprintd.enable` on unstable

### Build log

```
error: builder for '/nix/store/sihgqdng207j2yah1czl2v71sd864522-fprintd-1.94.2.drv' failed with exit code 1;
       last 10 log lines:
       > Program xmllint found: NO
       > Program python3 found: YES (/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3)
       > WARNING: You should add the boolean check kwarg to the run_command call.
       >          It currently defaults to false,
       >          but it will default to true in future releases of meson.
       >          See also: https://github.com/mesonbuild/meson/issues/9300
       >
       > meson.build:156:8: ERROR: Problem encountered: Python3 module 'pypamtest' required by test suite not found
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/sihgqdng207j2yah1czl2v71sd864522-fprintd-1.94.2.drv'.
error (ignored): error: cannot unlink '/tmp/nix-build-ceph-18.2.1.drv-3/build/ceph-18.2.1/src/boost/tools/boost_install/test/iostreams': Directory not empty
error: 1 dependencies of derivation '/nix/store/f6cay888n664ilr51415s9c48nvfpygz-chfn.pam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cx8zwdlwqwji3g7hldkqb0yfvcdqx3kh-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yv95ldnkjv6rwdmqaqn73mj1dhcn8pw1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zyhdvip338f9x7f3kwy0sr9zc6f0k9hh-nixos-system-nixos-24.11.20240708.655a58a.drv' failed to build
```

### Notify maintainers

@abbradar 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326105
