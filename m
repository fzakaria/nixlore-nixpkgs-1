From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix cuda support
Date: Sun, 31 Dec 2023 11:44:06 +0000
Message-ID: <277709.rc1438870089@nixpkgs.nixlore.dev>
In-Reply-To: <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
References: <277709@nixpkgs.nixlore.dev> <277709.patch.47fc482e58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277709#discussion_r1438870089
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -17,30 +16,19 @@
>  , openclSupport ? false
>  , clblast
>  
> -, openblasSupport ? !rocmSupport
> +, openblasSupport ? !rocmSupport && !cudaSupport

Doesn't have to be openblas (although some extra work is required to make the `blas` shim work). I think it's better to make it `blasSupport`
