From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.qemu-user segfaults on startup on arm64
Date: Sun, 22 Dec 2024 17:50:52 +0000
Message-ID: <366902.c2558536242@nixpkgs.nixlore.dev>
In-Reply-To: <366902@nixpkgs.nixlore.dev>
References: <366902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366902#issuecomment-2558536242
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can also be reproduced when running cross `qemu-x86_64` under native qemu `qemu-aarch64` on `x86_64-linux` host:

```bash
nix build github:nixos/nixpkgs/d3c42f187194c26d9f0309a8ecc469d6c878ce33#pkgsCross.aarch64-multiplatform.pkgsStatic.qemu-user
qemu_x86=$(realpath result/bin/qemu-x86_64)
nix build github:nixos/nixpkgs/d3c42f187194c26d9f0309a8ecc469d6c878ce33#qemu-user
result/bin/qemu-aarch64 $qemu_x86
# [1]    1887873 segmentation fault (core dumped)  result/bin/qemu-aarch64 $qemu_x86
```

This might make it easier to debug without an aarch64 host.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
