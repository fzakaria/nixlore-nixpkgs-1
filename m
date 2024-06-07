From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexec-tools: fix compiling with llvm
Date: Fri, 07 Jun 2024 07:12:24 +0000
Message-ID: <317942.rc1630752141@nixpkgs.nixlore.dev>
In-Reply-To: <317942.patch.b51cf6ec0e0b@nixpkgs.nixlore.dev>
References: <317942@nixpkgs.nixlore.dev> <317942.patch.b51cf6ec0e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317942#discussion_r1630752141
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

```suggestion
  ] ++ lib.optional (stdenv.buildPlatform.useLLVM or false) ./fix-purgatory-llvm-libunwind.patch;
```

shouldn't this be buildPlatform since the linker is getting run on the buildHost?
```
nix-repl> pkgsLLVM.buildPlatform.useLLVM
false
```
huh -- that is unexpected. i'm confused.
