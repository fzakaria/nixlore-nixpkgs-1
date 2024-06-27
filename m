From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.0 -> 1.4.1
Date: Thu, 27 Jun 2024 15:17:42 +0000
Message-ID: <316178.c2194998615@nixpkgs.nixlore.dev>
In-Reply-To: <316178@nixpkgs.nixlore.dev>
References: <316178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316178#issuecomment-2194998615
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build `binutils` in the nix community builder (aarch64-darwin).
```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/316178/merge#meson"

error: builder for '/nix/store/1mqan5la0b6qy0a3ya0wq2yzfdga7w1i-binutils-2.42.drv' failed with exit code 2;
       last 10 log lines:
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[4]: *** [Makefile:747: libctf-nobfd.la] Error 1
       > make[4]: Leaving directory '/private/tmp/nix-build-binutils-2.42.drv-0/binutils-2.42/libctf'
       > make[3]: *** [Makefile:1250: all-recursive] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-binutils-2.42.drv-0/binutils-2.42/libctf'
       > make[2]: *** [Makefile:646: all] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-binutils-2.42.drv-0/binutils-2.42/libctf'
       > make[1]: *** [Makefile:10168: all-libctf] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-binutils-2.42.drv-0/binutils-2.42'
       > make: *** [Makefile:1031: all] Error 2
       For full logs, run 'nix log /nix/store/1mqan5la0b6qy0a3ya0wq2yzfdga7w1i-binutils-2.42.drv'.
error: 1 dependencies of derivation '/nix/store/fas14mfsabc5x7dznvbypdqz7wswjnzh-cctools-binutils-darwin-16.0.6-973.0.1.drv' failed to build
```
Cause:
```
  CCLD     libctf.la
  CCLD     libctf-nobfd.la
Undefined symbols for architecture arm64:
  "_ctf_open", referenced from:
      _ctf_link_add_ctf in libctf_nobfd_la-ctf-link.o
      _ctf_link_deduplicating_count_inputs in libctf_no>
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1>
make[4]: *** [Makefile:747: libctf-nobfd.la] Error 1
make[4]: Leaving directory '/private/tmp/nix-build-binu>
make[3]: *** [Makefile:1250: all-recursive] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-binu>
make[2]: *** [Makefile:646: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-binu>
make[1]: *** [Makefile:10168: all-libctf] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-binu>
make: *** [Makefile:1031: all] Error 2
```
