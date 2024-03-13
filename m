From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 10:18:14 +0000
Message-ID: <291305.rc1522940570@nixpkgs.nixlore.dev>
In-Reply-To: <291305.rc1522574218@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.rc1522574218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522940570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24069,31 +24069,7 @@ with pkgs;
> [...]
> -  }).overrideAttrs { pname = "nvtop-msm"; };
> -  nvtop-nvidia = (callPackage ../tools/system/nvtop {
> -    amd = false;
> -    intel = false;
> -    msm = false;
> -    nvidia = true;
> -  }).overrideAttrs { pname = "nvtop-nvidia"; };
> +  nvtopPackages = import ../tools/system/nvtop { inherit callPackage; };

TBH specifically for these new attributes, since many of them require non-free dependencies, Hydra won't build them too, but for a different reason :). Still though, making them appear in `nix search nixpkgs` is important.
