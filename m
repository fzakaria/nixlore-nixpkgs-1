From: "oryjkov" <oryjkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/binfmt: Add option to use static emulators when available
Date: Mon, 28 Apr 2025 15:15:08 +0000
Message-ID: <334859.c2835597189@nixpkgs.nixlore.dev>
In-Reply-To: <334859@nixpkgs.nixlore.dev>
References: <334859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334859#issuecomment-2835597189
X-GitHub-Login: oryjkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm unable to build a static qemu on an **aarch64 system** on nixos. The error is below, looks awfully suspicious with that mismatching `-fpic` case, but might be a red herring. I could provide more info, but its pretty much just setting these two options and rebuild.

```
  boot.binfmt.emulatedSystems = ["x86_64-linux"];
  boot.binfmt.preferStaticEmulators = true; # https://github.com/NixOS/nixpkgs/pull/334859
```

Error message

```
...
/nix/store/mr6idv9b1rg9rvv18cray856zhrfgysm-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/libhogweed.a(ecc-secp224r1.o): in function `nettle_get_secp_224r1':
(.text+0x484): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `_nettle_secp_224r1' defined in .data.rel.ro section in /nix/store/mr6idv9b1rg9rvv18cray856zhrfgysm-nettle-static-aarch64-unknown-linux-musl-3.10.1/lib/
libhogweed.a(ecc-secp224r1.o)
/nix/store/w05zsdll6wdvzs931hvq4bj3lvfdsimj-aarch64-unknown-linux-musl-binutils-2.44/bin/aarch64-unknown-linux-musl-ld: (.text+0x484): warning: too many GOT entries for -fpic, please recompile with -fPIC
/nix/store/w05zsdll6wdvzs931hvq4bj3lvfdsimj-aarch64-unknown-linux-musl-binutils-2.44/bin/aarch64-unknown-linux-musl-ld: final link failed
collect2: error: ld returned 1 exit status```
