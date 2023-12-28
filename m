From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Fix building with rocmSupport
Date: Thu, 28 Dec 2023 23:59:15 +0000
Message-ID: <277415.rc1437925345@nixpkgs.nixlore.dev>
In-Reply-To: <277415.rc1437921500@nixpkgs.nixlore.dev>
References: <277415@nixpkgs.nixlore.dev> <277415.rc1437921500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277415#discussion_r1437925345
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -17,15 +17,11 @@
>  , openclSupport ? false
>  , clblast
>  
> -, openblasSupport ? true
> +, openblasSupport ? !rocmSupport && !cudaSupport

Hmm, the assert will have to be updated too then.

I don't use cuda, so I can only test rocm, opencl, and openblas. I can make it just `!rocmSupport` and `!cudaSupport` can be added if a cuda user has an issue.
