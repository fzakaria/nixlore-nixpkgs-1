From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Fri, 15 Dec 2023 15:21:08 +0000
Message-ID: <274479.rc1428096710@nixpkgs.nixlore.dev>
In-Reply-To: <274479.rc1428073751@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev> <274479.rc1428073751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#discussion_r1428096710
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -233,20 +238,20 @@ self = stdenv.mkDerivation {
>      python3Packages.python # for shebang
>    ] ++ lib.optionals haveWayland [ wayland wayland-protocols ]
>      ++ lib.optionals stdenv.isLinux [ libomxil-bellagio libva-minimal udev lm_sensors ]
> -    ++ lib.optionals enableOpenCL [ llvmPackages.libclc llvmPackages.clang llvmPackages.clang-unwrapped spirv-llvm-translator ]
> +    ++ lib.optionals needsRust [ llvmPackages.libclc llvmPackages.clang llvmPackages.clang-unwrapped spirv-llvm-translator ]

So options are:
1. Weird conditional that mix Rust and LLVM;
2. Always pull all deps (now including Rust, Clang, SPIR-V, and subdeps) but keep Clover and Rusticl meson-options switchable;
3. Pull all deps and build the same stuff in all architectures.
