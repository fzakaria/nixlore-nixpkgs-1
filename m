From: "nsbuitrago" <nsbuitrago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama 0.1.31 -> 0.1.33
Date: Mon, 13 May 2024 02:32:19 +0000
Message-ID: <309330.c2106526537@nixpkgs.nixlore.dev>
In-Reply-To: <309330@nixpkgs.nixlore.dev>
References: <309330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309330#issuecomment-2106526537
X-GitHub-Login: nsbuitrago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested this (by running `nix-build -A ollama.passthru.tests` in the nixpkgs root), and 0.1.33 has the same problem as 0.1.32 (see #304823) in that it breaks the rocm compilation. It seems that everything builds right, until the end when a check in the build script finds that the compiled artifact doesn't have any dependencies on the rocm libraries. I did test what happens if I disable the check and run the compiled ollama binary anyway, but it just crashes almost instantly after running it.

as far as missing dependencies, I was able to get passed this using the rocm-core package in rocmPath. There is a collision between rocmPackages-clr and clr from rocm-core, so I removed it for now to test.

```
  rocmPath = buildEnv {
    name = "rocm-path";
    paths = [
      rocmPackages.hipblas
      rocmPackages.rocblas
      rocmPackages.rocsolver
      rocmPackages.rocsparse
      rocmPackages.rocm-device-libs
      rocmClang
      rocmPackages.rocm-core
    ];
  };
```

I also had to set the CLBlast_DIR path and append some paths to CMAKE_PREFIX_PATH at the pre-build step for this to work for me.

```
  preBuild = ''
    # disable uses of `git`, since nix removes the git directory
    export OLLAMA_SKIP_PATCHING=true
    # build llama.cpp libraries for ollama
    # set CLBlast_DIR and append ROCM path to CMAKE_PREFIX_PATH
    ${lib.optionalString enableRocm
      ''export CLBlast_DIR="${clblast}/lib/cmake/CLBlast" \
      export CMAKE_PREFIX_PATH="${rocmPath}:${rocmPackages.rocm-comgr}/lib/cmake:$CMAKE_PREFIX_PATH" ''}
    go generate ${lib.optionalString enableRocm ''-tags rocm''} ./...
  '';
```

However, this brings me to other errors, specifically with building for gfx1010. It seems like some libraries are still not built correctly. I have played around with the build script but have had no luck for now.
