From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: create dummy crtstuff on S390 as well
Date: Mon, 23 Oct 2023 22:48:01 +0000
Message-ID: <262885.rc1369340961@nixpkgs.nixlore.dev>
In-Reply-To: <262885.patch.9582d0ad5733@nixpkgs.nixlore.dev>
References: <262885@nixpkgs.nixlore.dev> <262885.patch.9582d0ad5733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262885#discussion_r1369340961
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix b/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
> @@ -42,11 +42,14 @@ in
> [...]
>    # https://www.openwall.com/lists/musl/2022/11/09/3
>    #
> -  + lib.optionalString stdenv.targetPlatform.isLoongArch64 ''
> ++ lib.optionalString stdenv.targetPlatform.isLoongArch64 ''
>    touch libgcc/config/loongarch/crt{i,n}.S
>  ''
> ++ lib.optionalString stdenv.targetPlatform.isS390 ''
> +  touch libgcc/config/s390/crt{i,n}.S

```suggestion
+ lib.optionalString (stdenv.targetPlatform.isLoongArch64 || stdenv.targetPlatform.isS390) ''
  touch libgcc/config/${stdenv.targetPlatform.parsed.cpu.family}/crt{i,n}.S
''
```

for these 3 systems the  `parsed.cpu.family` is the same as the name in `config/`
```
nix-repl> :p pkgsCross.loongarch64-linux.stdenv.targetPlatform.parsed.cpu.family
"loongarch"

nix-repl> :p pkgsCross.s390.stdenv.targetPlatform.parsed.cpu.family
"s390"

nix-repl> :p pkgsCross.s390x.stdenv.targetPlatform.parsed.cpu.family
"s390"
```
for riscv it's the same too
but not for aarch64-multiplatform

so it can only be relied on in some cases so we could use it here but with a comment that it's not always correct
