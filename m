From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cuda-modules: apply lessons learned from cross-compilation attempts
Date: Thu, 18 Apr 2024 10:14:44 +0000
Message-ID: <301416.rc1570428895@nixpkgs.nixlore.dev>
In-Reply-To: <301416.rc1568915626@nixpkgs.nixlore.dev>
References: <301416@nixpkgs.nixlore.dev> <301416.rc1568915626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301416#discussion_r1570428895
X-GitHub-Login: SomeoneSerge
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

I don't see any other usages of `cmakeCudaArchitectures` 🤔
