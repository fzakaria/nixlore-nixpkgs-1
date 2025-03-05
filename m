From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:18:43 +0000
Message-ID: <367695.rc1981379886@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981379886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
> @@ -9,46 +8,79 @@
> [...]
>  buildPythonPackage rec {
> -  pname = "tensile";
> -  version = "6.0.2";
> +  pname = if isTensileLite then "tensilelite" else "tensile";
> +  # Using a specific commit which has code object compression support from after the 6.3 release
> +  # Without compression packages are too large for hydra
> +  version = "unstable-2024-12-10";
>    format = "pyproject";

Something for an other PR: convert things to pyproject = true
