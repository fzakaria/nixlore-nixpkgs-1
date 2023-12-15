From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Fri, 15 Dec 2023 15:13:26 +0000
Message-ID: <274479.rc1428086348@nixpkgs.nixlore.dev>
In-Reply-To: <274479.rc1428073751@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev> <274479.rc1428073751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#discussion_r1428086348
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

We will want these deps for the 32-bits NVK, but (at least right now) we don't build Clover or Rusticl in our 32-bits mesa.
