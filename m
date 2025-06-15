From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: add extra passthru
Date: Sun, 15 Jun 2025 08:57:10 +0000
Message-ID: <412568.rc2147497789@nixpkgs.nixlore.dev>
In-Reply-To: <412568.rc2147496705@nixpkgs.nixlore.dev>
References: <412568@nixpkgs.nixlore.dev> <412568.rc2147496705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412568#discussion_r2147497789
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -299,6 +300,7 @@ let
>  
>          passthru =
>            previousAttrs.passthru or { }
> +          // extraPassthru
>            // basicArgs

For example:

```
nix-repl> legacyPackages.x86_64-linux.linuxPackages_zen.kernel.passthru
{
  baseVersion = "6.14.7";
  commonMakeFlags = [ ... ];
  commonStructuredConfig = { ... };
  config = { ... };
  configEnv = «derivation /nix/store/ncilq58kr4pl2r10pqgnwnm0sgbwkggm-linux-zen-6.14.7.drv»;
  configfile = «derivation /nix/store/c1nfai5wq9x84wljlisqb2pri1r615s3-linux-config-6.14.7.drv»;
  extraMakeFlags = [ ... ];
  features = { ... };
  isHardened = false;
  isLibre = false;
  isXen = true;
  isZen = true;
  kernelAtLeast = «lambda versionAtLeast @ /nix/store/8ky1s7q96lz5n6gpyb6gdsiqhxin6dfr-source/lib/strings.nix:1944:24»;
  kernelOlder = «lambda versionOlder @ /nix/store/8ky1s7q96lz5n6gpyb6gdsiqhxin6dfr-source/lib/strings.nix:1910:22»;
  kernelPatches = [ ... ];
  modDirVersion = "6.14.7-zen1";
  moduleBuildDependencies = [ ... ];
  pname = "linux-zen";
  src = «derivation /nix/store/2by3j92cr187df98ijql39jj813az299-source.drv»;
  stdenv = «derivation /nix/store/ljjhsmahjyc0l49q4v21mkzrhn2p24ra-stdenv-linux.drv»;
  structuredExtraConfig = { ... };
  tests = { ... };
  updateScript = [ ... ];
  version = "6.14.7";
  withRust = true;
}
```

I don't think things like `src` or `stdenv` is supposed to be in `passthru`.
