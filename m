From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 01 Jan 2025 15:36:44 +0000
Message-ID: <367695.rc1900419682@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc1900417199@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc1900417199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1900419682
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -135,88 +158,140 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ((CORE_LIM = CORE_LIM >= 3 ? 3 : CORE_LIM))
> +    fi
> +    CORE_LIM=$(( ''${NIX_LOAD_LIMIT:-''${CORE_LIM:-$(nproc)}} / 2 ))
> +    # Set HIPCC_JOBS with min and max constraints
> +    export HIPCC_JOBS=$CORE_LIM
> +    export HIPCC_JOBS_LINK=$CORE_LIM
> +    export CFLAGS="''${CFLAGS:-} -parallel-jobs=$CORE_LIM"
> +    export CXXFLAGS="''${CXXFLAGS:-} -parallel-jobs=$CORE_LIM"

Another alternative is setting `-DHIP_CLANG_NUM_PARALLEL_JOBS=XX` should work for most AMD repos and won't work for most third-party projects that that use amdclang iirc.
