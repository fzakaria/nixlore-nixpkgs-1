From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: fix compiling with llvm
Date: Sat, 15 Jun 2024 06:33:19 +0000
Message-ID: <317942.rc1640811692@nixpkgs.nixlore.dev>
In-Reply-To: <317942.rc1630752141@nixpkgs.nixlore.dev>
References: <317942@nixpkgs.nixlore.dev> <317942.rc1630752141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317942#discussion_r1640811692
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

>  did have an approved upstream PR to fix [llvm/llvm-project#94965](https://github.com/llvm/llvm-project/pull/94965) but was unable to merge due to an email requirement.

update: maintainer merged a fix https://github.com/llvm/llvm-project/commit/8cc6a2469c95f0815487c442495a829c337913c4 so shouldn't be an issue for llvm19

doesn't effect this change tho.
