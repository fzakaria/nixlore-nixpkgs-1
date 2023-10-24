From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: create dummy crtstuff on S390 as well
Date: Tue, 24 Oct 2023 07:42:32 +0000
Message-ID: <262885.rc1369745775@nixpkgs.nixlore.dev>
In-Reply-To: <262885.patch.9582d0ad5733@nixpkgs.nixlore.dev>
References: <262885@nixpkgs.nixlore.dev> <262885.patch.9582d0ad5733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262885#discussion_r1369745775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix b/pkgs/development/compilers/gcc/common/libgcc-buildstuff.nix
> @@ -42,11 +42,11 @@ in
> [...]
>    # as the platform forces .init_array support.
>    #
>    # https://www.openwall.com/lists/musl/2022/11/09/3
>    #
> -  + lib.optionalString stdenv.targetPlatform.isLoongArch64 ''
> -  touch libgcc/config/loongarch/crt{i,n}.S
> ++ lib.optionalString (stdenv.targetPlatform.isLoongArch64 || stdenv.targetPlatform.isS390) ''
> +  touch libgcc/config/${stdenv.targetPlatform.parsed.cpu.family}/crt{i,n}.S

```suggestion
  # parsed.cpu.family won't be correct for all platforms.
  touch libgcc/config/${stdenv.targetPlatform.parsed.cpu.family}/crt{i,n}.S
```
