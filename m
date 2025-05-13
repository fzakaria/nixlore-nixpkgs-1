From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 06:19:09 +0000
Message-ID: <406668.rc2086001942@nixpkgs.nixlore.dev>
In-Reply-To: <406668@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#discussion_r2086001942
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
> @@ -13,7 +13,7 @@ makeSetupHook {
>    propagatedBuildInputs = [ autoFixElfFiles ];
>  
>    substitutions = {
> -    libcudaPath = "${cuda_compat}/compat";
> +    libcudaPath = if cuda_compat != null then "${cuda_compat}/compat" else null;

Hm I thought this should've been sufficient: https://github.com/NixOS/nixpkgs/pull/405031/files#diff-f0756e113cff4d541c62e50496aca47492801463cb75266b75732935906ffe63R19-R27
