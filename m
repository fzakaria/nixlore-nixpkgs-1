From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 13:04:46 +0000
Message-ID: <314845.c2132214858@nixpkgs.nixlore.dev>
In-Reply-To: <314845@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#issuecomment-2132214858
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sucessfully built the following platforms:
```
❯ nix build -L -f . pkgsCross.aarch64-multiplatform.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/kspcl6xn0vgmrz4xjdla33vzk2ihjs79-busybox-aarch64-unknown-linux-gnu-1.36.1

❯ nix build -L -f . pkgsCross.gnu64.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/8f374gs3k9glc4rwycgivc1wj1a6n7qz-busybox-x86_64-unknown-linux-gnu-1.36.1

❯ nix build -L -f . pkgsCross.riscv64.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/7rgj3dy5dd9bkk97m23c8nyi2hi48s51-busybox-riscv64-unknown-linux-gnu-1.36.1

❯ nix build -L -f . pkgsCross.ppc64.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/z7npv0g76kliin7igcjs23amsd503idk-busybox-powerpc64-unknown-linux-gnuabielfv2-1.36.1

❯ nix build -L -f . pkgsCross.powernv.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/3w6j46nkg2i85h6mx07vslmx4jxjxm9d-busybox-powerpc64le-unknown-linux-gnu-1.36.1
```

On `loongarch64` we don't have `musl` available, so it tries to statically link with `glibc` with expected (bad) results:
```
❯ nix build -L -f . pkgsCross.loongarch64-linux.busybox-sandbox-shell; nix-store --query --requisites result
/nix/store/z5i8sca0z4wywky6aj78g06rpshd131r-libgcc-loongarch64-unknown-linux-gnu-13.2.0
/nix/store/ak68mapbyn9zpkvmh3a6dqb1k7w6vgnc-glibc-loongarch64-unknown-linux-gnu-2.39-52
/nix/store/r81i6qzi6r6ibgnkv699k90qg93hb3kk-busybox-loongarch64-unknown-linux-gnu-1.36.1
```
