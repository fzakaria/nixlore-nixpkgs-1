From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 21:04:27 +0000
Message-ID: <367695.rc1978192302@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.22f36c62ba3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978192302
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
> @@ -1,112 +1,238 @@
> [...]
> +      preBuild = ''
> +        echo "Building ${part}"
> +        makeFlagsArray+=($makeTargets)
> +        substituteInPlace Makefile \
> +          --replace-fail '.NOTPARALLEL:' ""
> +      '';
> +      # grep -v mha Makefile
> +      # exit 1

leftover debug code
