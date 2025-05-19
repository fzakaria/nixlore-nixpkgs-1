From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Mon, 19 May 2025 06:51:16 +0000
Message-ID: <391730.c2889821614@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2889821614
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was indeed unclear and incomplete. I can install `copilot-language-server` but not `copilot-language-server-fhs`. What I cannot install anymore is the Emacs `copilot` package which now depends on `copilot-language-server-fhs`.
```session
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs#copilot-language-server-fhs
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'copilot-language-server'
         whose name attribute is located at /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/stdenv/generic/make-derivation.nix:439:13

       … while evaluating attribute 'buildCommand' of derivation 'copilot-language-server'
         at /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘glibc-nolibgcc-2.40-66’ in /nix/store/126fp22lvqmnfv1p290vcpmbf8yab4a5-source/pkgs/development/libraries/glibc/default.nix:217 is not available on the requested hostPlatform:
         hostPlatform.config = "arm64-apple-darwin"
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
I can create a separate issue but I thought maybe FHS isn't supposed to work on darwin anyway.
