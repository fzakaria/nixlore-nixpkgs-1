From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: knime
Date: Sat, 06 Jul 2024 08:22:20 +0000
Message-ID: <324990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324990
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
[nix@87a9f8f3b6a231:~/Downloads] cat knime.nix 
# knime.nix
{
  stdenv,
  fetchzip,
}:

stdenv.mkDerivation {
  pname = "knime";
  version = "5.2.5";

  src = fetchzip {
    url = "https://download.knime.org/analytics-platform/linux/knime_5.2.5.linux.gtk.x86_64.tar.gz";
    sha256 = "4g0CvCqF1tHk0unNyeGlV3krLkyvVmA1B1D1J+svT+s=";
  };

  installPhase = ''
    mkdir -p $out/bin
    cp knime $out/bin
  '';
}
```

``` 
[nix@87a9f8f3b6a231:~/Downloads] cat default.nix 
# default.nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in
{
  knime.nix = pkgs.callPackage ./knime.nix { };
}
```

```
[nix@87a9f8f3b6a231:~/Downloads] sudo nix-build -A knime.nix
these 2 derivations will be built:
  /nix/store/wyrpg0kg8a4bahqks11dvy3869f2fzdn-source.drv
  /nix/store/dla918jr781d3wzgap4hkpk61q2bagxv-knime-5.2.5.drv
these 23 paths will be fetched (4.82 MiB download, 27.38 MiB unpacked):
  /nix/store/gisf1pybvzqh54p6bqi0j5jphf7yh4wy-curl-8.8.0
  /nix/store/faxwwqxm0gx52avxvig2nw6g9kj8ghq5-curl-8.8.0-bin
  /nix/store/9zifdbbqh2rwd8g92zjhax7s337i9lnk-curl-8.8.0-dev
  /nix/store/wbhgv927amhi9p91is56m4awgmgawhn3-curl-8.8.0-man
  /nix/store/qcqmiq1mb3pkk2bxbj6d6gb2fk9knk8l-file-5.45
  /nix/store/j0mrpdnbaajjfdzi171ji1ia0gy2yndq-glibc-locales-2.39-52
  /nix/store/mzg9fi1jl69kvf979axsbfsi1wzay53c-gnu-config-2024-01-01
  /nix/store/18z454gyz0wpb641rw6gpqk0vi4wbxy6-gnumake-4.4.1
  /nix/store/a44rv0x9hrjhi62dlcy5bh0xyf6rgj3v-libkrb5-1.21.2
  /nix/store/jygpq62ygh357jih77cl55ks23888lbb-libkrb5-1.21.2-dev
  /nix/store/lqi7xhy7cwfxl5kjcnk26k6id0fqkm1y-libssh2-1.11.0
  /nix/store/z34q08316lfq1rkx2birn1b0wyaccndh-libssh2-1.11.0-dev
  /nix/store/gj508ky9dssivckp7960fdglr99y80v7-mirrors-list
  /nix/store/qm3izmaw5wn5r1abi751bwr5czm4v5xn-nghttp2-1.61.0
  /nix/store/cl742p1xay1zkqp2mhhxf0fy1xs1x9vr-nghttp2-1.61.0-dev
  /nix/store/b5f6xzdwi2h8y7r131j0g539ry3b9yg8-nghttp2-1.61.0-lib
  /nix/store/xn1zd4kcyk0vq5xfqk0ra97q35gd1v60-openssl-3.0.13
  /nix/store/5dafgb8dlx02nlnxnbjk7makilq48a8b-openssl-3.0.13-bin
  /nix/store/j2bgrijz55i0bkzdqfjxzb4v0px8mc9q-openssl-3.0.13-dev
  /nix/store/pdqndw2kgjv8l3kd5ii0c833jqmxdanq-patchelf-0.15.0
  /nix/store/5gl8z4mxbfx4x4r5lamq9ccv4n7l6f1i-stdenv-linux
  /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux
  /nix/store/zls41s2455b6pw5d35sslf6v3gvz9349-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/mzg9fi1jl69kvf979axsbfsi1wzay53c-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/j0mrpdnbaajjfdzi171ji1ia0gy2yndq-glibc-locales-2.39-52' from 'https://cache.nixos.org'...
copying path '/nix/store/qcqmiq1mb3pkk2bxbj6d6gb2fk9knk8l-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/18z454gyz0wpb641rw6gpqk0vi4wbxy6-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/gj508ky9dssivckp7960fdglr99y80v7-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/pdqndw2kgjv8l3kd5ii0c833jqmxdanq-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/wbhgv927amhi9p91is56m4awgmgawhn3-curl-8.8.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/qm3izmaw5wn5r1abi751bwr5czm4v5xn-nghttp2-1.61.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a44rv0x9hrjhi62dlcy5bh0xyf6rgj3v-libkrb5-1.21.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b5f6xzdwi2h8y7r131j0g539ry3b9yg8-nghttp2-1.61.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/xn1zd4kcyk0vq5xfqk0ra97q35gd1v60-openssl-3.0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/zls41s2455b6pw5d35sslf6v3gvz9349-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/cl742p1xay1zkqp2mhhxf0fy1xs1x9vr-nghttp2-1.61.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/5gl8z4mxbfx4x4r5lamq9ccv4n7l6f1i-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/jygpq62ygh357jih77cl55ks23888lbb-libkrb5-1.21.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lqi7xhy7cwfxl5kjcnk26k6id0fqkm1y-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/5dafgb8dlx02nlnxnbjk7makilq48a8b-openssl-3.0.13-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gisf1pybvzqh54p6bqi0j5jphf7yh4wy-curl-8.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j2bgrijz55i0bkzdqfjxzb4v0px8mc9q-openssl-3.0.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/faxwwqxm0gx52avxvig2nw6g9kj8ghq5-curl-8.8.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/z34q08316lfq1rkx2birn1b0wyaccndh-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9zifdbbqh2rwd8g92zjhax7s337i9lnk-curl-8.8.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/wyrpg0kg8a4bahqks11dvy3869f2fzdn-source.drv'...

trying https://download.knime.org/analytics-platform/linux/knime_5.2.5.linux.gtk.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  701M  100  701M    0     0  11.2M      0  0:01:02  0:01:02 --:--:-- 39.8M
unpacking source archive /build/knime_5.2.5.linux.gtk.x86_64.tar.gz
building '/nix/store/dla918jr781d3wzgap4hkpk61q2bagxv-knime-5.2.5.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/g10691h0fkgh1z39azvpjv8q4zvydic4-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5
shrinking /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5/bin/knime
checking for references to /build/ in /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5...
patching script interpreter paths in /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5
stripping (with command strip and flags -S -p) in  /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5/bin
/nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5
```

```
[nix@87a9f8f3b6a231:~/Downloads] knime_5.2.5/knime 
Could not start dynamically linked executable: knime_5.2.5/knime
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

```
[nix@87a9f8f3b6a231:~/Downloads] ldd /nix/store/bd7fwyky1h36l36casai82q25praxm49-knime-5.2.5/bin/knime 
	linux-vdso.so.1 (0x00007ffd3ff2f000)
	libpthread.so.0 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libpthread.so.0 (0x0000748f32775000)
	libdl.so.2 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libdl.so.2 (0x0000748f32770000)
	libc.so.6 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib/libc.so.6 (0x0000748f32582000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib64/ld-linux-x86-64.so.2 (0x0000748f3277c000)
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[root@87a9f8f3b6a231:~] nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11pre647193.9f4128e00b0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324990
