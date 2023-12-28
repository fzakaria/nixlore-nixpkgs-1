From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Fix building with rocmSupport
Date: Thu, 28 Dec 2023 23:39:26 +0000
Message-ID: <277415.rc1437921500@nixpkgs.nixlore.dev>
In-Reply-To: <277415.patch.6cf4c910f9e3@nixpkgs.nixlore.dev>
References: <277415@nixpkgs.nixlore.dev> <277415.patch.6cf4c910f9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277415#discussion_r1437921500
X-GitHub-Login: NickCao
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

I'm now not entirely sure it should be these two, since openblas support only conflicts with opencl support and rocm suport, not cuda right?
