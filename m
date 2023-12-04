From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: support building with CUDA < 11.4 with cudatoolkit
Date: Mon, 04 Dec 2023 20:13:56 +0000
Message-ID: <272091.rc1414436959@nixpkgs.nixlore.dev>
In-Reply-To: <272091.patch.d2800c585b0b@nixpkgs.nixlore.dev>
References: <272091@nixpkgs.nixlore.dev> <272091.patch.d2800c585b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272091#discussion_r1414436959
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -1,85 +1,113 @@
> [...]
> -    moveToOutput lib/libnccl_static.a $dev
> -  '';
> +    postFixup = ''
> +      moveToOutput lib/libnccl_static.a $dev
> +    '';
>  
> -  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-unused-function" ];
> +    env.NIX_CFLAGS_COMPILE = toString ["-Wno-unused-function"];

Since we change the formatting, can you move this closer to maekFlags and preConfigure?
