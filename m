From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Fri, 17 Nov 2023 09:56:48 +0000
Message-ID: <268067.rc1397014244@nixpkgs.nixlore.dev>
In-Reply-To: <268067.patch.32db619aeee5@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev> <268067.patch.32db619aeee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#discussion_r1397014244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -151,6 +151,15 @@ in
> [...]
>  
> +### RISC-V
> +
> +
> +# https://gcc.gnu.org/git?p=gcc.git;a=commit;h=f797260adaf52bee0ec0e16190bbefbe1bfc3692
> +# Fixes errors like:
> +#     ld: [...]: undefined reference to `__atomic_exchange_1'
> +++ optional targetPlatform.isRiscV ./riscv-inline-subword-atomic-ops.patch

```suggestion
++ optional targetPlatform.isRiscV ./riscv-inline-subword-atomic-ops.patch
```

This needs version bounds limiting it to the major versions of gcc which you have personally verified it applies cleanly to.
