From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Wed, 20 Mar 2024 07:21:43 +0000
Message-ID: <281576.rc1531601441@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1530899452@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1530899452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1531601441
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
> @@ -32,31 +47,36 @@ final: _: {
> [...]
> -          ./auto-add-opengl-runpath-hook.sh
> +          ./auto-add-driver-runpath-hook.sh
>        )
>        {};
>  
> -  # autoAddCudaCompatRunpathHook hook must be added AFTER `setupCudaHook`. Both
> +  # Deprecated: an alias kept for compatibility. Consider removing after 24.11
> +  autoAddOpenGLRunpathHook = final.autoAddDriverRunpath;

I think there have been more instances added since this PR was last updated.
