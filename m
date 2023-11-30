From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.libiio
Date: Thu, 30 Nov 2023 16:41:13 +0000
Message-ID: <271226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271226
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

It is not possible to compile (but also cross compile) the static version of libiio:

1. `nix build "github:NixOs/nixpkgs#pkgsStatic.libiio"` or `nix build "github:NixOs/nixpkgs#pkgsCross.aarch64-multiplatform.pkgsStatic.libiio"`

### Build log

```
$ nix build "github:NixOs/nixpkgs#pkgsStatic.libiio" 
error: builder for '/nix/store/9v3kss64g392gglmk32zvc72k3gz9bs2-perl-static-x86_64-unknown-linux-musl-5.38.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_set_ANYOF_arg':
       > re_comp.c:(.text+0xb310): multiple definition of `Perl_set_ANYOF_arg'; libperl.a(regcomp.o):regcomp.c:(.text+0x8380): first defined here
       > /nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFM_contents':
       > re_comp.c:(.text+0xd530): multiple definition of `Perl_get_ANYOFM_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0xa250): first defined here
       > /nix/store/w9dk8id4zmvmwqy42dyqc2k56nf14qvb-x86_64-unknown-linux-musl-binutils-2.40/bin/x86_64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFHbbm_contents':
       > re_comp.c:(.text+0xd600): multiple definition of `Perl_get_ANYOFHbbm_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0xa320): first defined here
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:154: perl] Error 1
       > make[1]: Leaving directory '/build/perl-5.38.0'
       > make: *** [Makefile:87: all] Error 2
       For full logs, run 'nix log /nix/store/9v3kss64g392gglmk32zvc72k3gz9bs2-perl-static-x86_64-unknown-linux-musl-5.38.0.drv'.
error: 1 dependencies of derivation '/nix/store/hm5248rgz9j4i8a4zlwrr7iliin18083-avahi-static-x86_64-unknown-linux-musl-0.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i7ijs9qr6cwvn1n613gp10brgd81dq9a-libiio-static-x86_64-unknown-linux-musl-0.24.drv' failed to build

```

```
$ nix build "github:NixOs/nixpkgs#pkgsCross.aarch64-multiplatform.pkgsStatic.libiio"
error: builder for '/nix/store/x4bgpx0imsajc1vajnlph2clcdrg60xs-perl-static-aarch64-unknown-linux-musl-5.38.0.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/flrx5swv7a6g4lxb2004g5pfwg933nzi-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_set_ANYOF_arg':
       > re_comp.c:(.text+0xa910): multiple definition of `Perl_set_ANYOF_arg'; libperl.a(regcomp.o):regcomp.c:(.text+0x79a4): first defined here
       > /nix/store/flrx5swv7a6g4lxb2004g5pfwg933nzi-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFM_contents':
       > re_comp.c:(.text+0xc794): multiple definition of `Perl_get_ANYOFM_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0x94d0): first defined here
       > /nix/store/flrx5swv7a6g4lxb2004g5pfwg933nzi-aarch64-unknown-linux-musl-binutils-2.40/bin/aarch64-unknown-linux-musl-ld: lib/auto/re/re.a(re_comp.o): in function `Perl_get_ANYOFHbbm_contents':
       > re_comp.c:(.text+0xc884): multiple definition of `Perl_get_ANYOFHbbm_contents'; libperl.a(regcomp.o):regcomp.c:(.text+0x95c0): first defined here
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:154: perl] Error 1
       > make[1]: Leaving directory '/build/perl-5.38.0'
       > make: *** [Makefile:87: all] Error 2
       For full logs, run 'nix log /nix/store/x4bgpx0imsajc1vajnlph2clcdrg60xs-perl-static-aarch64-unknown-linux-musl-5.38.0.drv'.
error: 1 dependencies of derivation '/nix/store/2ynqpwv02pnx0qa9kyvfivafhvswsgyw-avahi-static-aarch64-unknown-linux-musl-0.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yjp2xk3x9ar3872p441gj6qncfw3yc0l-libiio-static-aarch64-unknown-linux-musl-0.24.drv' failed to build
```

### Notify maintainers

@thoughtpolice 

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271226
