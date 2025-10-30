From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Thu, 30 Oct 2025 12:41:34 +0000
Message-ID: <348202.c3467799146@nixpkgs.nixlore.dev>
In-Reply-To: <348202@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#issuecomment-3467799146
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this is the cause:
```
$ nix build github:nixos/nixpkgs/pull/348202/merge#azure-sdk-for-cpp
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'azure-sdk-for-cpp'
         whose name attribute is located at /nix/store/lwqqlpkagx92wnbd02dz7z5ppqvh42s6-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'azure-sdk-for-cpp'
         at /nix/store/lwqqlpkagx92wnbd02dz7z5ppqvh42s6-source/pkgs/stdenv/generic/make-derivation.nix:603:13:
          602|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
          603|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
             |             ^
          604|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘opentelemetry-cpp-1.23.0’ in /nix/store/lwqqlpkagx92wnbd02dz7z5ppqvh42s6-source/pkgs/by-name/op/opentelemetry-cpp/package.nix:96 is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
