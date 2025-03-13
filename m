From: "eihqnh" <eihqnh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: picolibc
Date: Thu, 13 Mar 2025 13:28:28 +0000
Message-ID: <368022.c2721263003@nixpkgs.nixlore.dev>
In-Reply-To: <368022@nixpkgs.nixlore.dev>
References: <368022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368022#issuecomment-2721263003
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cant get to build it for `x86`, keep getting
> 
> ```
> FAILED: semihost/machine/x86/bios
> gcc  -o semihost/machine/x86/bios semihost/machine/x86/bios.p/bios.S.o -Wl,--as-needed -Wl,--no-undefined -nostdlib -m32 -Wl,--build-id=none -T /build/source/semihost/machine/x86/bios.ld
> /nix/store/j7p46r8v9gcpbxx89pbqlh61zhd33gzv-binutils-2.43.1/bin/ld: semihost/machine/x86/bios section `.note.gnu.property' will not fit in region `bios'
> ```
> 
> despite using the latest revision (where the fix pr is merged)
> 
> {
>   stdenv,
>   fetchFromGitHub,
>   meson,
>   ninja,
>   lib,
> }:
> 
> stdenv.mkDerivation (finalAttrs: {
>   name = "picolibc";
>   version = "1.8.8-unstable-2024-11-17";
> 
>   src = fetchFromGitHub {
>     owner = "picolibc";
>     repo = "picolibc";
>     # On latest release, x86 bios ld-script fails.
>     # see: https://github.com/picolibc/picolibc/pull/839
>     rev = "b92478f0686b84832114dcfd2d6facde693380f7";
>     hash = "sha256-SinUFpBAkyEaUIH1eOiJdxxS/4zjbvfW6mz+Y3tgAGo=";
>   };
> 
>   nativeBuildInputs = [ meson ninja ];
> 
>   meta = {
>     description = "C library designed for embedded 32- and 64- bit systems";
>     license = with lib.licenses; [ bsd2 bsd3 ];
>   };
> })

Hi,I'm new to embeded world.
New Arm Toolchain is based on LLVM and picolibc. Looks work well?
https://github.com/arm/arm-toolchain/tree/arm-software/arm-software/embedded
