From: "dajamox" <dajamox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vendor-reset - fails building for newer kernels
Date: Thu, 26 Sep 2024 15:34:00 +0000
Message-ID: <344679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344679
X-GitHub-Login: dajamox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add `pkgs.linuxKernel.packages.linux_xanmod_latest.vendor-reset` to `environment.systemPackages` and rebuild.

### Build log
```
error: builder for '/nix/store/0psil5vwmgqld3qsslbmr33yv9pl1v7i-vendor-reset-unstable-2021-02-16-6.10.10.drv' failed with exit code 2;
       last 10 log lines:
       >       |     ^~~~~~~~~~~~~~~~~~~~
       > /build/source/src/amd/amdgpu/vega10_reg_init.c:29:5: warning: no previous prototype for 'vega10_reg_base_init' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
       >    29 | int vega10_reg_base_init(struct amd_fake_dev *adev)
       >       |     ^~~~~~~~~~~~~~~~~~~~
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/bi6pv2rvzcccycsqiz11880bzs5wb3a1-linux-xanmod-6.10.10-dev/lib/modules/6.10.10-xanmod1/source/scripts/Makefile.build:244: /build/source/src/amd/amdgpu/atom.o] Error 1
       > make[2]: *** [/nix/store/bi6pv2rvzcccycsqiz11880bzs5wb3a1-linux-xanmod-6.10.10-dev/lib/modules/6.10.10-xanmod1/source/Makefile:2080: /build/source] Error 2
       > make[1]: *** [/nix/store/bi6pv2rvzcccycsqiz11880bzs5wb3a1-linux-xanmod-6.10.10-dev/lib/modules/6.10.10-xanmod1/source/Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/bi6pv2rvzcccycsqiz11880bzs5wb3a1-linux-xanmod-6.10.10-dev/lib/modules/6.10.10-xanmod1/build'
       > make: *** [Makefile:8: build] Error 2
       For full logs, run 'nix log /nix/store/0psil5vwmgqld3qsslbmr33yv9pl1v7i-vendor-reset-unstable-2021-02-16-6.10.10.drv'.
```
### Additional context

It has an update to build on kernels newer than 6.8+ which should be included as a patch or just move to latest commit, and also needs the udev rules to be included and installed.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344679
