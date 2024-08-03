From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] febio: 3.6 -> 4.7; febio-studio: 1.6.1 -> 2.7
Date: Sat, 03 Aug 2024 17:11:04 +0000
Message-ID: <331864.rc1702848868@nixpkgs.nixlore.dev>
In-Reply-To: <331864.rc1702840679@nixpkgs.nixlore.dev>
References: <331864@nixpkgs.nixlore.dev> <331864.rc1702840679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331864#discussion_r1702848868
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  substituteAll,
> +  cmake,
> +  ninja,
> +  zlib,
> +  darwin,
> +  mklSupport ? true,

Yeah, I get the impression that you’re really just meant to use it:

> FEBio requires the Intel Math Kernel Library (MKL) in order to utilize the Pardiso linear solver and some of the iterative linear solvers. This library can be downloaded as part of the Intel oneAPI Base Toolkit from Intel's website: https://software.intel.com/content/www/us/en/develop/tools/oneapi/base-toolkit.html. In the absence of MKL, FEBio will default to using the Skyline linear solver. However, the Pardiso solver is significantly faster and more memory-efficient than the Skyline solver, and it is strongly recommended that the Pardiso solver be used.
