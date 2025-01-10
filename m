From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 10 Jan 2025 01:47:58 +0000
Message-ID: <331011.rc1909663800@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1909663800
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -1,42 +1,38 @@
> [...]
> -    ]
> -    ++ lib.optional (
> -      stdenv.targetPlatform.isLinux && !(targetPackages.isStatic or false)
> -    ) "-Wl,-dynamic-linker=${targetPackages.stdenv.cc.bintools.dynamicLinker}";
> -}
> +    mv $out/bin/${targetPrefix}c++ $out/bin/${targetPrefix}clang++
> +    mv $out/bin/${targetPrefix}cc $out/bin/${targetPrefix}clang
> +    mv $out/bin/${targetPrefix}ld.lld $out/bin/${targetPrefix}ld

```suggestion
    mv $out/bin/cc $out/bin/clang
    mv $out/bin/c++ $out/bin/clang++
```
