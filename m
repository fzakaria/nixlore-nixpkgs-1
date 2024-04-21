From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: carapace
Date: Sun, 21 Apr 2024 14:33:50 +0000
Message-ID: <305607.c2068066449@nixpkgs.nixlore.dev>
In-Reply-To: <305607@nixpkgs.nixlore.dev>
References: <305607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305607#issuecomment-2068066449
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh.... Appears to be related to podman:

`❯ nix build github:nixos/nixpkgs/nixpkgs-unstable#podman
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'podman-5.0.2'
         whose name attribute is located at /nix/store/zahlgvbc6arwzbr357xk50ds5c5krr0k-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'patches' of derivation 'podman-5.0.2'
         at /nix/store/zahlgvbc6arwzbr357xk50ds5c5krr0k-source/pkgs/stdenv/generic/make-derivation.nix:395:14:
          394|
          395|       inherit patches;
             |              ^
          396|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘conmon-2.1.10’ in /nix/store/zahlgvbc6arwzbr357xk50ds5c5krr0k-source/pkgs/applications/virtualization/conmon/default.nix:45 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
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
`
