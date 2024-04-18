From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 01:46:38 +0000
Message-ID: <301416.rc1569784811@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1568915626@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1568915626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1569784811
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
> @@ -207,6 +211,16 @@ let
>        # E.g. "-gencode=arch=compute_75,code=sm_75 ... -gencode=arch=compute_86,code=compute_86"
>        gencodeString = strings.concatStringsSep " " gencode;
>  
> +      # cmakeCudaArchitectures :: List String
> +      # A list of CUDA capabilities without dots, suitable for passing to CMake.
> +      # E.g. [ "75" "86" ]
> +      cmakeCudaArchitectures = lists.map dropDot cudaCapabilities;

I did it mostly for the hassle or avoiding the need to re-write `dropDot` in multiple places. It's my preference to keep it, but if you're strongly opposed to it I can remove it. Thoughts @SomeoneSerge?
