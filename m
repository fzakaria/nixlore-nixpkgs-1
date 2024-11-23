From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sat, 23 Nov 2024 08:02:45 +0000
Message-ID: <331011.rc1855145938@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1855145938
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -1,42 +1,37 @@
> [...]
> -      "${stdenv.targetPlatform.parsed.cpu.name}-${stdenv.targetPlatform.parsed.kernel.name}-${stdenv.targetPlatform.parsed.abi.name}"
> -    ]
> -    ++ lib.optional (
> -      stdenv.targetPlatform.isLinux && !(targetPackages.isStatic or false)
> -    ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
> -}
> +    mv $out/bin/c++ $out/bin/clang++
> +    mv $out/bin/cc $out/bin/clang

```suggestion
    mv $out/bin/cc $out/bin/clang
    mv $out/bin/c++ $out/bin/clang++
    mv $out/bin/ld.lld $out/bin/ld
```
