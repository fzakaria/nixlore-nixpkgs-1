From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Thu, 27 Feb 2025 22:26:47 +0000
Message-ID: <384588.rc1974424763@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1966861937@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1966861937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1974424763
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,7 +43,7 @@ let
>    );
>  
>    forceRust = features.rust or false;
> -  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +  kernelSupportsRust = lib.versionAtLeast version "6.7" && !stdenv.hostPlatform.isi686;

Currently working on a second revision / followup changes, what are we thinking about this as a concept? I'm aware that I can probably make it look a lot nicer with a few more tricks.

```nix
  kernelSupportsRust =
    (lib.versionAtLeast version "6.7" && (
      stdenv.hostPlatform.isx86_64
    ))
    || (lib.versionAtLeast version "6.8" && (
      stdenv.hostPlatform.isLoongArch64
    ))
    || (lib.versionAtLeast version "6.9" && (
      stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLittleEndian
    ))
    || (lib.versionAtLeast version "6.10" && (
      # GCC is known to be broken: https://lore.kernel.org/lkml/31885EDD-EF6D-4EF1-94CA-276BA7A340B7@kernel.org/T/
      # A matching restriction was officially introduced with v6.12.
      stdenv.hostPlatform.isRiscV64 && !stdenv.cc.isGNU
    ))
    || (lib.versionAtLeast version "6.13" && (
      stdenv.hostPlatform.isAarch64
    ));
```
