From: "bglebrun" <bglebrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: citrix_workspace
Date: Tue, 24 Jun 2025 07:28:05 +0000
Message-ID: <419476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419476
X-GitHub-Login: bglebrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Verify system unstable input is on latest
2. NIXPKGS_ALLOW_UNFREE=1 nix-shell --impure -I nixpkgs=channel:nixpkgs-unstable -p citrix_workspace

### Relevant log output

```console
setting RPATH to: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
auto-patchelf: 4 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/UtilDaemon
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/.selfservice-wrapped
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/storebrowse
error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/.configmgr-wrapped
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/9dkbmgy7ai5lnczwsj341qqmxzpsjc6y-citrix-workspace-25.03.0.66.drv' failed with exit code 1;
       last 25 log lines:
       > searching for dependencies of /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/lib/third_party/libopencv_core.so.4.10.0
       >     libz.so.1 -> found: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/lib/third_party/libopencv_imgcodecs.so.4.10.0
       >     libopencv_imgproc.so.410 -> found: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib
       >     libpng16.so.16 -> found: /nix/store/lz73ncj1hw1szsn7bmcynn7f0j2y6q6n-libpng-apng-1.6.47/lib
       >     libz.so.1 -> found: /nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib
       >     libopencv_core.so.410 -> found: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib:/nix/store/lz73ncj1hw1szsn7bmcynn7f0j2y6q6n-libpng-apng-1.6.47/lib:/nix/store/vx438ll7xvv9q5ns8mqpphsg2dxg9yi9-zlib-1.3.1/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > searching for dependencies of /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/lib/third_party/libopencv_imgproc.so.4.10.0
       >     libopencv_core.so.410 -> found: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib
       >     libstdc++.so.6 -> found: /nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib
       >     libgcc_s.so.1 -> found: /nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > setting RPATH to: /nix/store/anzsh0dv093yn1y1vk660avr1mr2j0ha-opencv4-compat/lib:/nix/store/l7d6vwajpfvgsd3j4cr25imd1mzb7d1d-gcc-14.3.0-lib/lib:/nix/store/h8x8m2vcaqd13sm794q5l3yrynbf3h0q-gcc-14.3.0-libgcc/lib
       > auto-patchelf: 4 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/UtilDaemon
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/.selfservice-wrapped
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/storebrowse
       > error: auto-patchelf could not satisfy dependency libxml2.so.2 wanted by /nix/store/rf5b8y4n21j1hgbqlj7h5prrgxgb8pgf-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/.configmgr-wrapped
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

On latest 25.03.0.66 , as that's the tarball I had to import prior to running the nix-shell command

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.05 (Warbler), 25.05.20250622.c7ab752`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/m9ixqfn070r888862v5q94fhjrqppxrf-source`

### Notify maintainers

@flacks 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419476
