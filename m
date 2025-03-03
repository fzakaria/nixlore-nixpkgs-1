From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 03 Mar 2025 21:21:59 +0000
Message-ID: <367695.rc1978250641@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1978250641
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
> @@ -0,0 +1,219 @@
> [...]
> +    postPatch = ''
> +      rm -rf tensilelite
> +        #   sed -i '1i variable_watch(__CMAKE_C_COMPILER_OUTPUT)' CMakeLists.txt
> +        # sed -i '1i variable_watch(__CMAKE_CXX_COMPILER_OUTPUT)' CMakeLists.txt
> +        # sed -i '1i variable_watch(OUTPUT)' CMakeLists.txt
> +      mkdir -p build/Tensile/library
> +      # substituteInPlace tensilelite/Tensile/Ops/gen_assembly.sh \
> +      #   --replace-fail '. ''${venv}/bin/activate' 'set -x; . ''${venv}/bin/activate'

debug leftovers?
