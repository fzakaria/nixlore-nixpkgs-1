From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: suport "all" in galliumDrivers and vulkanDrivers; purge enableOpenCL
Date: Fri, 15 Dec 2023 15:07:29 +0000
Message-ID: <274479.rc1428079040@nixpkgs.nixlore.dev>
In-Reply-To: <274479.rc1428073852@nixpkgs.nixlore.dev>
References: <274479@nixpkgs.nixlore.dev> <274479.rc1428073852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274479#discussion_r1428079040
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -214,9 +218,10 @@ self = stdenv.mkDerivation {
>      # Clover, old OpenCL frontend
>      "-Dgallium-opencl=icd"
>      "-Dopencl-spirv=true"
> -
>      # Rusticl, new OpenCL frontend
> -    "-Dgallium-rusticl=true" "-Drust_std=2021"

It's logically impossible to have `enableOpenCL` without `needsRust` (`needsRust = enableOpenCL || haveNVK`).
