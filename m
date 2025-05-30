From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Fri, 30 May 2025 10:27:48 +0000
Message-ID: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I am trying to update the entire system:

```
boot = {
    
    kernelPackages = pkgs.linuxPackages_latest;
    
  };
  hardware= {
    nvidia = {
      package = pkgs.linuxPackages_latest.nvidia_x11; 
    };
   };

```

```
error: builder for '/nix/store/h36x5g78ydsjh7y0p8g6dw4n77mpnbyc-nvidia-x11-570.144-6.15.drv' failed with exit code 2;
       last 25 log lines:
       >    30 | #include "nv-firmware.h"
       >       |          ^~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv.o] Error 1
       > nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
       >    24 | #include "nv-dmabuf.h"
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
       >    25 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-dmabuf.o] Error 1
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-pci.o] Error 1
       > nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
       >    28 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: nvidia/nv-i2c.o] Error 1
       > make[3]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-570.144/kernel'
       > make[1]: *** [Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run:
         nix log /nix/store/h36x5g78ydsjh7y0p8g6dw4n77mpnbyc-nvidia-x11-570.144-6.15.drv
error: 1 dependencies of derivation '/nix/store/n0rwsyfmgc1gkd28smynmqn88f1bb4x7-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/45j95s1w37867fqykjf6jpprnmj6mzg9-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zv64m38hh9rlyz6m07w6c3qkrnml396x-linux-6.15-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l9fhwpwzp65p5arg5ciiyqd9dwh73a59-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6hy9idbz7wzbgmybxpc159zzwm7ywmc-nixos-system-tank0-25.05.20250528.7282cb5.drv' failed to build
```

### Steps to reproduce

```
sudo nix flake update
sudo nix flake update --flake /etc/nixos
```

### Expected behaviour

Compile

### Screenshots

_No response_

### Relevant log output

```console
Compile log

Derive([("bin","/nix/store/jl3xrb25r4mjsrwv1cmybn8ai588zddk-nvidia-x11-570.144-6.15-bin","",""),("firmware","/nix/store/5f4hwx44qdwxhcsk5dcnzjbi6zphhhiy-nvidia-x11-570.144-6.15-firmware","",""),("lib32","/nix/store/rv1dmhws7k3bshnyrl4kgb1xdrdwy0zz-nvidia-x11-570.144-6.15-lib32","",""),("out","/nix/store/mld82c0jsxcyp3malq98vdv2hhg6flsl-nvidia-x11-570.144-6.15","","")],[("/nix/store/00nvy8mjci3jnpi7bj1maznpglmb89nx-libXext-1.3.6.drv",["out"]),("/nix/store/09dz12vzqdzh79jf8p92gl82954pjz0r-dbus-1.14.10.drv",["lib"]),("/nix/store/0gbxdh6ddbw291j2wb1d5vy2s0mmkm0z-nuke-references.drv",["out"]),("/nix/store/0n42zlkbz26q3r5286m031vgiyh8ry7b-libXrandr-1.5.4.drv",["out"]),("/nix/store/1xwi4abi5l85fh4vhap94r3xc1n5i5hx-jq-1.7.1.drv",["dev"]),("/nix/store/4ddnbvf5p756wbs5pmsl33qa8bhr6d2z-libdrm-2.4.124.drv",["out"]),("/nix/store/4mslnnv00aci2cn0agr65h078ycyx8r7-libX11-1.8.12.drv",["out"]),("/nix/store/6msj3r8dyrkjfr6d7vdrsy527f4hnpjy-wayland-1.23.1.drv",["out"]),("/nix/store/8icgn6fifaps8cjalv8rz74y0sw1mrv5-libdrm-2.4.124.drv",["out"]),("/nix/store/9ll2gfsvkl18arpxs1d127dy0fbzqfgv-linux-6.15.drv",["dev"]),("/nix/store/a30vi06q0xmm5km8vyf0ry305rw46yig-openssl-3.4.1.drv",["out"]),("/nix/store/a4pqzwssajg56bjrrqfj8fzb79k49n8n-pahole-1.29.drv",["out"]),("/nix/store/a78m07i92v8fv00ak8ahxgymn9jzlp6h-which-2.23.drv",["out"]),("/nix/store/awx0ip25qqkd06r7lvcqmx497bi15nxw-zstd-1.5.7.drv",["dev"]),("/nix/store/dbbsarq7va1k2vzxkr1fjs4xgn40g5y7-libXv-1.0.13.drv",["out"]),("/nix/store/dli42vprv2n094886nc1b5pz465vxsnv-libXrandr-1.5.4.drv",["out"]),("/nix/store/dmh4lvmq6n8hy56q93kplvnfnlwqzzv5-zlib-1.3.1.drv",["out"]),("/nix/store/dn1p8rwhia442203fgsd0p37hgcmjpzy-openssl-3.4.1.drv",["out"]),("/nix/store/fyksxsk3x6mhdsih8c72pr882l9qypxy-uname.drv",["out"]),("/nix/store/gjpil0ipscw4j95pk2icfgxvjkkb9baw-mesa-libgbm-25.0.1.drv",["out"]),("/nix/store/hncfx1szpjkbgbjv9vi03lmsry6r8x54-libglvnd-1.7.0.drv",["out"]),("/nix/store/iil13waphxfr0hkkfrlg680w68qlgzp2-zlib-1.3.1.drv",["out"]),("/nix/store/irlb23v1chrgp31gmva413w7f7hjvs25-libglvnd-1.7.0.drv",["out"]),("/nix/store/j7gncb121z415wwf3pph66a9mh7mgfrf-mesa-libgbm-25.0.1.drv",["out"]),("/nix/store/kcb8jrc3y2byynrqy1w9aaf3hbnjdy83-rustc-wrapper-1.86.0.drv",["out"]),("/nix/store/ljjhsmahjyc0l49q4v21mkzrhn2p24ra-stdenv-linux.drv",["out"]),("/nix/store/lpp4sir4hva1x3lxw9yx3jvc5jjk9q51-libxcb-1.17.0.drv",["out"]),("/nix/store/lwx4pdwy5y928pxq2bhyphn5gjcyz9sc-libXext-1.3.6.drv",["out"]),("/nix/store/pfwrdq54fab78l6sbz6sa6c41xf79byi-wayland-1.23.1.drv",["out"]),("/nix/store/qvmmh30b6qa455s6djnn7791zrq4kh1h-perl-5.40.0.drv",["out"]),("/nix/store/rfkzz952hz2d58d90mscxvk87v5wa5bz-bash-5.2p37.drv",["out"]),("/nix/store/rhn24jmcxxa8qas6ggyw1v5fdnamn2rh-libXv-1.0.13.drv",["out"]),("/nix/store/rl2pzmsa4ssp0j3v5l1z5q0pd5ixw0a3-libarchive-3.7.8.drv",["dev"]),("/nix/store/sjzbql9ja7p7c08ziagba11cnvj6lsz9-gcc-14.2.1.20250322.drv",["lib"]),("/nix/store/v2rkh1z24jkh1w0pg0wnqpkzh7hriz7q-libX11-1.8.12.drv",["out"]),("/nix/store/wsifhbm5qnglr28vm9p99pj0v13256kp-NVIDIA-Linux-x86_64-570.144.run.drv",["out"]),("/nix/store/xvriknxlbzgl59xm25abdvmkmxnd70rm-libxcb-1.17.0.drv",["out"]),("/nix/store/yskfbcaf73g69cnjds4imy8wkw0y65zw-dbus-1.14.10.drv",["lib"]),("/nix/store/z1jf0ldqbjsz3zlswkw15mqxcni10r8m-rust-bindgen-0.71.1.drv",["out"]),("/nix/store/z7gam7i8k5ahv948mrhm8yxkr1vcyyp1-elfutils-0.192.drv",["dev"])],["/nix/store/kmbz1bb73qj86vc2s3s0zx0v8sdh02cw-builder.sh","/nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh"],"x86_64-linux","/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash",["-e","/nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh","/nix/store/kmbz1bb73qj86vc2s3s0zx0v8sdh02cw-builder.sh"],[("NIX_HARDENING_ENABLE","bindnow fortify fortify3 relro stackclashprotection stackprotector strictoverflow zerocallusedregs"),("__structuredAttrs",""),("bin","/nix/store/jl3xrb25r4mjsrwv1cmybn8ai588zddk-nvidia-x11-570.144-6.15-bin"),("buildInputs",""),("builder","/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash"),("cmakeFlags",""),("configureFlags",""),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("disallowedReferences","/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev"),("doCheck",""),("doInstallCheck",""),("dontPatchELF","1"),("dontStrip","1"),("firmware","/nix/store/5f4hwx44qdwxhcsk5dcnzjbi6zphhhiy-nvidia-x11-570.144-6.15-firmware"),("hardeningDisable","pic format"),("i686bundled","1"),("kernel","/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev"),("kernelVersion","6.15.0"),("lib32","/nix/store/rv1dmhws7k3bshnyrl4kgb1xdrdwy0zz-nvidia-x11-570.144-6.15-lib32"),("libPath","/nix/store/c61m7nxa6qcv43wk044fr6b3lyg2bw3b-libdrm-2.4.124/lib:/nix/store/gmirqf6vp6rskn2dhfyd7haphy6kjnvk-libXext-1.3.6/lib:/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib:/nix/store/pvbpklrd1b25sqk93bd6cya8ypwy7p3q-libXv-1.0.13/lib:/nix/store/0jiignrsjnmzagq2mjd0mjqmjrm2r0rg-libXrandr-1.5.4/lib:/nix/store/qn01pv62sbpzbsy0a6m0q23syrmkk3bv-libxcb-1.17.0/lib:/nix/store/srby6wmvg7dp454pwb6qvaxdiri38sc1-zlib-1.3.1/lib:/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib:/nix/store/mxyi7nahmxs41d2xnyfx9kvanqh3p706-wayland-1.23.1/lib:/nix/store/8dwssymr871fand7a7x75b24hp426khk-mesa-libgbm-25.0.1/lib:/nix/store/z88avybj8n2svi9wv1hl937k2k3mbc2d-libglvnd-1.7.0/lib:/nix/store/8pviily4fgsl02ijm65binz236717wfs-openssl-3.4.1/lib:/nix/store/yi0knhi2qccafj49a8yd76rizllzx7bd-dbus-1.14.10-lib/lib"),("libPath32","/nix/store/8jg1kqa5zs9yjmgx49lqw1v59nsa20lk-libdrm-2.4.124/lib:/nix/store/0939qmzvmsbfp62h199p508wq30cz9an-libXext-1.3.6/lib:/nix/store/f2j9mrxs7hhz0h7zw5kb0pxrg3hmsq5v-libX11-1.8.12/lib:/nix/store/57y4s2ln3p3jc7r4xg99rvdgqm0glqgi-libXv-1.0.13/lib:/nix/store/ryqfyi2fny7ikqbnscfjvpyc4kvhpdcn-libXrandr-1.5.4/lib:/nix/store/0g0szwn2vxpws5zxh9l2b9hyjm61ssjc-libxcb-1.17.0/lib:/nix/store/8cj5vgf5iq6mrbmkk3hhr6935q07aypr-zlib-1.3.1/lib:/nix/store/7c0v0kbrrdc2cqgisi78jdqxn73n3401-gcc-14.2.1.20250322-lib/lib:/nix/store/q49lk1j2ghic5wn6k0j541pkfc6q0a7f-wayland-1.23.1/lib:/nix/store/p947vnysdmh017sd7fnf98y4sc8x0ss0-mesa-libgbm-25.0.1/lib:/nix/store/jqsr7c72j8fg2r2wx44bjk0v8sg3mxj6-libglvnd-1.7.0/lib:/nix/store/n0cnzvvzj06s0c820a2rgxik854x6avj-openssl-3.4.1/lib:/nix/store/li0ahzmrrhwx1pqrs4wf413d0n6y32bq-dbus-1.14.10-lib/lib"),("makeFlags","ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build IGNORE_PREEMPT_RT_PRESENCE=1 NV_BUILD_SUPPORTS_HMM=1 SYSSRC=/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source SYSOUT=/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build"),("mesonFlags",""),("name","nvidia-x11-570.144-6.15"),("nativeBuildInputs","/nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0 /nix/store/45yfg18c7f2wzhawxfasvws3wys8lgnp-nuke-references /nix/store/dqcl4f3r1z7ck24rh9dw2i6506g7wky5-which-2.23 /nix/store/8kyckzscivn03liyw8fwx93lm3h21z9c-libarchive-3.7.8-dev /nix/store/yika3khvh871bvk5sgpcxfdbqznyi3w0-jq-1.7.1-dev /nix/store/5f9zdf40d4w3qg1znrn4xg8k63rvsbij-pahole-1.29 /nix/store/al9x8cr5xifp3qd2f5cdzh6z603kb5ps-perl-5.40.0 /nix/store/5ljzyppxf2cxqiw1hdzcnrqn029jzzf6-elfutils-0.192-dev /nix/store/ayq7km1dgjg1ffyljlglgwd2ahwc5wwb-uname /nix/store/x10zhllc0rhk1s1mhjvsrzvbg55802gj-zstd-1.5.7-dev /nix/store/9bc93rjal0wmb7cc5j0c94k5dfl2axiz-rustc-wrapper-1.86.0 /nix/store/xkz8aqqvvr2d23lhz79w5czkxplm177l-rust-bindgen-0.71.1"),("out","/nix/store/mld82c0jsxcyp3malq98vdv2hhg6flsl-nvidia-x11-570.144-6.15"),("outputDev","bin"),("outputs","out lib32 bin firmware"),("patches",""),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("src","/nix/store/gdjc88n2r8dz49dhmkqp8frv6akqgf57-NVIDIA-Linux-x86_64-570.144.run"),("stdenv","/nix/store/nivcx63drxqzm6pic6vm2wbkxl368w83-stdenv-linux"),("strictDeps",""),("system","x86_64-linux"),("useGLVND","1"),("useProfiles","1"),("version","570.144")])%
```

### Additional context

Upstream (?)
https://github.com/NVIDIA/open-gpu-kernel-modules/issues/866 --> Here, It happend with Open or not open.


### System metadata

```
copying path '/nix/store/zf280lsqj4562abhccwhwdpaswwhi9js-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250508.dda3dcd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/1yvl4w6xbqz33m5xffwy8811lad2gqw4-source`
```

### Notify maintainers

@Kiskae @edwtjo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412299
