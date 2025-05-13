From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_11_0.autoAddCudaCompatRunpath.libcudaPath: fix the eval
Date: Tue, 13 May 2025 06:20:57 +0000
Message-ID: <406668.rc2086004583@nixpkgs.nixlore.dev>
In-Reply-To: <406668.rc2086001942@nixpkgs.nixlore.dev>
References: <406668@nixpkgs.nixlore.dev> <406668.rc2086001942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406668#discussion_r2086004583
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

Tldr: we've had this exact patch before, I'm hoping to eliminate this hacks by setting the platforms right
