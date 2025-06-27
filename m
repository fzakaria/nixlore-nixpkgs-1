From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools-cross: add powerpc64-unknown-linux-gnuabielfv1
Date: Fri, 27 Jun 2025 18:15:46 +0000
Message-ID: <419955.c3013997721@nixpkgs.nixlore.dev>
In-Reply-To: <419955@nixpkgs.nixlore.dev>
References: <419955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419955#issuecomment-3013997721
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-compiled the bootstrapFiles on my x86_64 machine, copied them to my powerpc64 machine, hooked them up in the linux stdenv code and built my way to `stdenv` - after fixing some test failures in coreutils/diffutils/gnugrep & an issue JIT-enabled PCRE2 along the way. I think this should work.

```
puna@HC ~/D/nixpkgs (master)> nix-build --no-out-link . --argstr localSystem powerpc64-unknown-linux-gnuabielfv1 -A hello
/nix/store/bc2wzvayx88ipn6d0fxzwny1zhq1x8s5-hello-2.12.2
puna@HC ~/D/nixpkgs (master)> file /nix/store/bc2wzvayx88ipn6d0fxzwny1zhq1x8s5-hello-2.12.2/bin/hello 
/nix/store/bc2wzvayx88ipn6d0fxzwny1zhq1x8s5-hello-2.12.2/bin/hello: ELF 64-bit MSB executable, 64-bit PowerPC or cisco 7500, Power ELF V1 ABI, version 1 (SYSV), dynamically linked, interpreter /nix/store/4hmb090mxa5gcqn6wxnj6isb5zlb6v03-glibc-2.40-66/lib/ld64.so.1, for GNU/Linux 3.10.0, not stripped
puna@HC ~/D/nixpkgs (master)> /nix/store/bc2wzvayx88ipn6d0fxzwny1zhq1x8s5-hello-2.12.2/bin/hello 
Hello, world!
```
