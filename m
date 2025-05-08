From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Thu, 08 May 2025 13:30:57 +0000
Message-ID: <404973.rc2079726000@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2079726000
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -38,17 +38,45 @@ let
> [...]
> -  nvccCompatibilities = builtins.import ../development/cuda-modules/nvcc-compatibilities.nix;
> -  flags = callPackage ../development/cuda-modules/flags.nix { inherit cudaVersion gpus; };
> +  # As values created outside of the package set fixed-point, the presence of attributes (and their names) can rely on
> +  # these.
> +  # By that same proprety, changes to these values will not be reflected in the package set, since they exist outside
> +  # of the fixed-point.
> +  fixups = import ../development/cuda-modules/fixups { inherit lib; };
> +  gpus = import ../development/cuda-modules/gpus.nix;

> `# these`

I suppose this is a reminder that "Nix is strict in namesets" which is why "it's significant fixups are independent of the fix-point"

> will not be reflected

These values don't depend on the fix-point, but the fix-point does depend on these values.
