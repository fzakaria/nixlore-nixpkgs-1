From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Thu, 14 Mar 2024 13:18:06 +0000
Message-ID: <281576.rc1524865301@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1523620525@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1523620525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1524865301
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
> @@ -37,7 +37,7 @@ mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>    ] ++ lib.optionals cudaSupport [
> -    cudaPackages.autoAddOpenGLRunpathHook
> +    cudaPackages.autoAddDriverRunpathHook

I agree that `autoAddDriverRunpath` is IMHO already explicit enough (especially the autoAdd part) that we can get rid of the `Hook`. Another solution is to scope that within cudaPackages: `cudaPackages.hooks.autoAddDriverRunpath`, for example. I'm also fine having staying it the way it is right now, it's a bit verbose but at least not misleading.
