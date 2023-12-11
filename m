From: "janydoe" <janydoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Mon, 11 Dec 2023 11:21:32 +0000
Message-ID: <272063.c1849872233@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#issuecomment-1849872233
X-GitHub-Login: janydoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I cannot build blender without cuda after this PR.

```
       error: Package ‘cuda_nvcc-11.8.89’ in /nix/store/dbr6mg66gyrx0crzjjzwrf9bxg0v4kax-source/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix:168 has an unfree license (‘CUDA EULA’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "cuda_nvcc-11.8.89"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
