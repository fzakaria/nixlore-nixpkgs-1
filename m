From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 18 Jan 2024 14:01:42 +0000
Message-ID: <281576.rc1457484628@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457452376@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457452376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1457484628
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -45,10 +45,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ] ++ lib.optionals blasSupport [ pkg-config ] ++ lib.optionals cudaSupport [
>      cudaPackages.cuda_nvcc
> -
> -    # TODO: Replace with autoAddDriverRunpath
> -    # once https://github.com/NixOS/nixpkgs/pull/275241 has been merged
> -    cudaPackages.autoAddOpenGLRunpathHook

Oh, but I did, in fact :slightly_smiling_face: so it's good to go?
