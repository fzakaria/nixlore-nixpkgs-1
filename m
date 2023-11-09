From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.18.5-1 -> 2.19.3-1; build on platforms.linux
Date: Thu, 09 Nov 2023 23:25:07 +0000
Message-ID: <266077.rc1388696993@nixpkgs.nixlore.dev>
In-Reply-To: <266077.patch.b0052190817c@nixpkgs.nixlore.dev>
References: <266077@nixpkgs.nixlore.dev> <266077.patch.b0052190817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266077#discussion_r1388696993
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -77,7 +79,7 @@ backendStdenv.mkDerivation (finalAttrs: {
>      description = "Multi-GPU and multi-node collective communication primitives for NVIDIA GPUs";
>      homepage = "https://developer.nvidia.com/nccl";
>      license = licenses.bsd3;
> -    platforms = [ "x86_64-linux" ];
> -    maintainers = with maintainers; [ mdaiter orivej ];
> +    platforms = platforms.linux;

This diff adds support for eg aarch64-linux -- just double checking that that is intentional?
