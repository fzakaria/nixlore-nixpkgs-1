From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Thu, 21 Nov 2024 04:55:24 +0000
Message-ID: <331011.rc1851355733@nixpkgs.nixlore.dev>
In-Reply-To: <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.patch.2ca29c56efb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1851355733
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -68,24 +132,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      zig = finalAttrs.finalPackage;
> -    };
> -    stdenv = callPackage ./stdenv.nix {
> -      zig = finalAttrs.finalPackage;
> +    hook = callPackage ./hook.nix { zig = finalAttrs.finalPackage; };
> +
> +    bintools-unwrapped = callPackage ./bintools.nix { zig = finalAttrs.finalPackage; };
> +    bintools = wrapBintoolsWith { bintools = finalAttrs.finalPackage.bintools-unwrapped; };

Building `hello.override { stdenv = zigStdenv; }` fails with:

```
checking for ld used by clang... no
configure: error: no acceptable ld found in $PATH
```

It works with both:

```
hello.override { stdenv = overrideCC stdenv (zig.cc.override { inherit (gcc) bintools; }); }
hello.override { stdenv = overrideCC stdenv (zig.cc.override { inherit (clang) bintools; }); }
```
