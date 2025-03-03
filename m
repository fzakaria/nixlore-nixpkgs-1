From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 22:03:18 +0000
Message-ID: <367695.rc1978308400@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978308400
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix b/pkgs/development/rocm-modules/6/rocprofiler-register/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    "-DHIP_ROOT_DIR=${clr}"
> +    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
> +    # Manually define CMAKE_INSTALL_<DIR>
> +    # See: https://github.com/NixOS/nixpkgs/pull/197838
> +    "-DBUILD_TEST=OFF"
> +    "-DROCPROFILER_BUILD_TESTS=0"
> +    "-DROCPROFILER_BUILD_SAMPLES=0"
> +    "-DCMAKE_INSTALL_BINDIR=bin"

The comment should be 3 lines further down
