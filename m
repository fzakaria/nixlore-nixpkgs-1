From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 11 Sep 2024 05:47:34 +0000
Message-ID: <341087.c2342675126@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2342675126
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for also working on this.

But please note that a useful Limine distribution needs a host-tool and **cross-compiled** bootloader-artifacts. 

So for example, on a x86 machine, one wants to be able to have:

- the x86 host tool 
- the EFI bootloader images for aarch64, i386, x86_64 and riscv


in a hypothetical scenario where one creates a OS in Rust that should be bootable for multiple platforms...

Sure, one can use pkgsCross and assemble something together like this

```nix
limineCrossArtiacts = symlinkJoin = {
  paths = [
    pkgs.limine
    pkgs.pkgsCross.pkgsi686Linux.limine
    pkgs.pkgsCross.loongarch64-linux.limine 
    pkgs.pkgsCross.aarch64-multiplatform.limine
    pkgs.ppkgsCross.riscv64.limine 
  ]
}
```

but this will result in insane build times as all the cross toolchains need to be build. Right?

Therefore, it is an magnitude of order simpler to just use clang. As done in the CI of Limine: https://github.com/limine-bootloader/limine/blob/9b15ebed6213c56e9c6c5e99b65ee52d76077d4b/.github/workflows/check.yml#L22

With clang, and the right environment in a Nix derivation, we should get there. But I fully agree that the mixture of gcc and clang in the same project is tricky. 

Thanks for trying to fix this! But I'm very unsure how useful the Limine package will be with the proposed "host architecture only" approach.
