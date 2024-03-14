From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catch2_3: fix build on riscv
Date: Thu, 14 Mar 2024 10:51:27 +0000
Message-ID: <295243.rc1524637176@nixpkgs.nixlore.dev>
In-Reply-To: <295243.patch.fb1b6c9d5769@nixpkgs.nixlore.dev>
References: <295243@nixpkgs.nixlore.dev> <295243.patch.fb1b6c9d5769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295243#discussion_r1524637176
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
> @@ -31,9 +31,12 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
>    ];
>  
> -  # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
>    env = lib.optionalAttrs stdenv.isx86_32 {
> +    # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
>      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
> +  } // lib.optionalAttrs stdenv.hostPlatform.isRiscV {

It fails on armv7l-linux too: https://hydra.armv7l.xyz/build/27715/nixlog/1
```suggestion
  } // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
```
