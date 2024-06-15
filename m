From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: fix compiling with llvm
Date: Sat, 15 Jun 2024 00:31:21 +0000
Message-ID: <317942.rc1640560684@nixpkgs.nixlore.dev>
In-Reply-To: <317942.rc1630752141@nixpkgs.nixlore.dev>
References: <317942@nixpkgs.nixlore.dev> <317942.rc1630752141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317942#discussion_r1640560684
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kexec-tools/default.nix b/pkgs/os-specific/linux/kexec-tools/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/void-linux/void-packages/6c1192cbf166698932030c2e3de71db1885a572d/srcpkgs/kexec-tools/patches/ppc64-elfv2.patch";
>        sha256 = "19wzfwb0azm932v0vhywv4221818qmlmvdfwpvvpfyw4hjsc2s1l";
>      })
> -  ];
> +  ] ++ lib.optional (targetPlatform.useLLVM or false) ./fix-purgatory-llvm-libunwind.patch;

idk sill seems weird as hostPlatform is where the code will run
https://nix.dev/tutorials/cross-compilation
in other places we used `stdenv.cc.binutils.isLLVM` to query if the linker is `lld` tho there is also `stdenv.{build,host,target}Platform.linker` which resolves to actual linker {`bfd`, `lld`, `lld`}. did have an approved upstream PR to fix https://github.com/llvm/llvm-project/pull/94965 but was unable to merge due to an email requirement.

however, this seems perhaps overly pedantic
