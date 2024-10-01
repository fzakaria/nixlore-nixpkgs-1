From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Tue, 01 Oct 2024 10:41:42 +0000
Message-ID: <344665.c2385440116@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2385440116
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should be a strip in bintools:
> 
> https://github.com/NixOS/nixpkgs/blob/d78d09350ac7dfe503cf48cbc59764aef4157b9a/pkgs/development/compilers/llvm/common/bintools.nix#L32
> 
> (I'm assuming llvm-objcopy must be multi-call or something for it to be the target of the link.)

Only `stdenv.cc.bintools.bintools` has `strip`:

```
❯ nix-build -A pkgsLLVM.stdenv.cc.bintools 
/nix/store/rqlaazha773dz6xidv8nl2qbrn2j3fjw-x86_64-unknown-linux-gnu-llvm-binutils-wrapper-18.1.8

nixpkgs on  kernel-lld [$?] 
❯ ls result/bin | grep strip

❯ nix-build -A pkgsLLVM.stdenv.cc.bintools.bintools
/nix/store/kamnb5s922xg1hj0mkyjvds0bbaygy6w-llvm-binutils-18.1.8
 
❯ ls result/bin | grep strip                       
x86_64-unknown-linux-gnu-llvm-bitcode-strip
x86_64-unknown-linux-gnu-llvm-strip
x86_64-unknown-linux-gnu-strip
```

There is also a `llvm-strip` binary so the code in `bintools.nix` looks like a copy'n'paste issue that works by accident. :)
