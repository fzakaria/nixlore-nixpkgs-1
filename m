From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.autoAddCudaCompatRunpath: badPlatforms broken
Date: Wed, 07 May 2025 19:33:22 +0000
Message-ID: <405031.rc2078350819@nixpkgs.nixlore.dev>
In-Reply-To: <405031.patch.f5c6c167f1c2@nixpkgs.nixlore.dev>
References: <405031@nixpkgs.nixlore.dev> <405031.patch.f5c6c167f1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405031#discussion_r2078350819
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
> @@ -6,22 +6,24 @@
> [...]
>  }:
>  makeSetupHook {
>    name = "auto-add-cuda-compat-runpath-hook";
>    propagatedBuildInputs = [ autoFixElfFiles ];
>  
>    substitutions = {
> -    # Hotfix Ofborg evaluation
> -    libcudaPath = if flags.isJetsonBuild then "${cuda_compat}/compat" else null;

Presumed not an issue because this shouldn't be evaluated when `meta.unsupported`
