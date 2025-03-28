From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix to detect CUDA libraries
Date: Fri, 28 Mar 2025 16:00:55 +0000
Message-ID: <392458.rc2018939946@nixpkgs.nixlore.dev>
In-Reply-To: <392458.patch.7687b836c96a@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev> <392458.patch.7687b836c96a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458#discussion_r2018939946
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -94,6 +94,8 @@ stdenv'.mkDerivation rec {
>      ]
>      ++ lib.optionals cudaSupport [
>        autoAddDriverRunpath
> +      cudaPackages.cuda_nvcc
> +      (lib.getDev cudaPackages.cuda_cudart)

Note: `mkDerivation` automatically selects `getDev`.
Question: do you know how exactly the build platform's `cudart` is used and why host platform's `cudart` is insufficient?
