From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.terra on darwin
Date: Thu, 18 Apr 2024 08:59:31 +0000
Message-ID: <305013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305013
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I noticed that `rPackages.terra` doesn’t build successfully on darwin while trying to build packages on Github Actions. Here’s the `default.nix` I tried:

```
let
 pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/heads/master.tar.gz") {};
 rpkgs = builtins.attrValues {
   inherit (pkgs.rPackages) terra;
};
 system_packages = builtins.attrValues {
   inherit (pkgs) R;
};
in
 pkgs.mkShell {
   buildInputs = [ rpkgs system_packages ];
}
```

builds successfully on Ubuntu, [not on macOS](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/8734535584/job/23965414913).

As I don’t have the hardware, I figured I’d open this issue.

### Build log

```
building '/nix/store/jijyk08kamqm9yp0nqsc887if8wx9jlj-r-terra-1.7-71.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/kqq1zxx9ancmx14pyk2w5w1w363aky6a-terra_1.7-71.tar.gz
source root is terra
setting SOURCE_DATE_EPOCH to timestamp 1706718002 of file terra/MD5
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
Running phase: installPhase
* installing *source* package ‘terra’ ...
** package ‘terra’ successfully unpacked and MD5 sums checked
** using staged installation
configure: CC: clang
configure: CXX: /nix/store/vk5sglv5pjg949v50bk7l5wl48j528pp-clang-wrapper-16.0.6/bin/c++ -std=gnu++17
checking for gdal-config... /nix/store/fxcm05ffff86lrbv8vpc81csi0im35b3-gdal-3.8.5/bin/gdal-config
checking gdal-config usability... yes
configure: GDAL: 3.8.5
checking GDAL version >= 2.0.1... yes
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether clang accepts -g... yes
checking for clang option to enable C11 features... none needed
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for gdal.h... yes
checking GDAL: linking with --libs only... yes
checking GDAL: /nix/store/fxcm05ffff86lrbv8vpc81csi0im35b3-gdal-3.8.5/share/gdal/pcs.csv readable... no
checking GDAL: checking whether PROJ is available for linking:... yes
checking GDAL: checking whether PROJ is available for running:... yes
configure: GDAL: 3.8.5
configure: pkg-config proj exists, will use it
configure: using proj.h.
Package libtiff-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libtiff-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libtiff-4', required by 'proj', not found
configure: PROJ: 9.4.0
checking PROJ: checking whether PROJ and sqlite3 are available for linking:... no
configure: error: libproj or sqlite3 not found in standard or given locations.
ERROR: configuration failed for package ‘terra’
* removing ‘/nix/store/7z6lhpy93bvbgidcwdz4clqb0bsfq58p-r-terra-1.7-71/library/terra’
error: builder for '/nix/store/jijyk08kamqm9yp0nqsc887if8wx9jlj-r-terra-1.7-71.drv' failed with exit code 1;
       last 25 log lines:
       > checking for stdlib.h... yes
       > checking for string.h... yes
       > checking for inttypes.h... yes
       > checking for stdint.h... yes
       > checking for strings.h... yes
       > checking for sys/stat.h... yes
       > checking for sys/types.h... yes
       > checking for unistd.h... yes
       > checking for gdal.h... yes
       > checking GDAL: linking with --libs only... yes
       > checking GDAL: /nix/store/fxcm05ffff86lrbv8vpc81csi0im35b3-gdal-3.8.5/share/gdal/pcs.csv readable... no
       > checking GDAL: checking whether PROJ is available for linking:... yes
       > checking GDAL: checking whether PROJ is available for running:... yes
       > configure: GDAL: 3.8.5
       > configure: pkg-config proj exists, will use it
       > configure: using proj.h.
       > Package libtiff-4 was not found in the pkg-config search path.
       > Perhaps you should add the directory containing `libtiff-4.pc'
       > to the PKG_CONFIG_PATH environment variable
       > Package 'libtiff-4', required by 'proj', not found
       > configure: PROJ: 9.4.0
       > checking PROJ: checking whether PROJ and sqlite3 are available for linking:... no
       > configure: error: libproj or sqlite3 not found in standard or given locations.
       > ERROR: configuration failed for package ‘terra’
       > * removing ‘/nix/store/7z6lhpy93bvbgidcwdz4clqb0bsfq58p-r-terra-1.7-71/library/terra’
       For full logs, run 'nix log /nix/store/jijyk08kamqm9yp0nqsc887if8wx9jlj-r-terra-1.7-71.drv'.
error: 1 dependencies of derivation '/nix/store/w0d8jvppdrf628m9kckydxpvrmph6fcp-nix-shell.drv' failed to build
Error: Process completed with exit code 1.
```

### Additional context

Add any other context about the problem here.

### Notify maintainers

@jbedo 

I’m also notifying R users that are on darwin (afaik) who might be able to help: @philipp-baumann @nviets 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

- system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/va49ys5mj9nb766ln1ng4q5s4r7v0vpg-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305013
