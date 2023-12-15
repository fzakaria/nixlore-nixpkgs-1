From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Fri, 15 Dec 2023 15:02:47 +0000
Message-ID: <274479.rc1428074067@nixpkgs.nixlore.dev>
In-Reply-To: <274479.patch.de2d9b678b4b@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev> <274479.patch.de2d9b678b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#discussion_r1428074067
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -233,20 +238,20 @@ self = stdenv.mkDerivation {
> [...]
> +    ++ lib.optionals needsRust [ llvmPackages.libclc llvmPackages.clang llvmPackages.clang-unwrapped spirv-llvm-translator ]
>      ++ lib.optional withValgrind valgrind-light
>      ++ lib.optional haveZink vulkan-loader
>      ++ lib.optional haveDozen directx-headers;
>  
>    depsBuildBuild = [ pkg-config ]
> -    ++ lib.optional enableOpenCL buildPackages.stdenv.cc;
> +    ++ lib.optional needsRust buildPackages.stdenv.cc;

Wrong conditional here too?
