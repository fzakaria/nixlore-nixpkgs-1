From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 10:21:12 +0000
Message-ID: <291305.rc1522945294@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1522574680@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1522574680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522945294
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -768,6 +768,11 @@ mapAliases ({
>    noto-fonts-extra = noto-fonts; # Added 2023-04-08
>    NSPlist = nsplist; # Added 2024-01-05
>    nvidia-thrust = throw "nvidia-thrust has been removed because the project was deprecated; use cudaPackages.cuda_cccl";
> +  nvtop = throw "nvtop has been renamed to nvtopPackages.full"; # Added 2024-02-25
> +  nvtop-amd = throw "nvtop-amd has been renamed to nvtopPackages.amd"; # Added 2024-02-25
> +  nvtop-nvidia = throw "nvtop-nvidia has been renamed to nvtopPackages.nvidia"; # Added 2024-02-25
> +  nvtop-intel = throw "nvtop-intel has been renamed to nvtopPackages.intel"; # Added 2024-02-25
> +  nvtop-msm = throw "nvtop-msm has been renamed to nvtopPackages.msm"; # Added 2024-02-25

> Do you suggest to left old names as aliases for next release?

Yes, though from my experience, such attributes are usually left behind for years, unless you'd remember to remove them when the branch-off of the next-next release happens.
