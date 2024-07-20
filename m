From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: init at 0.1.1
Date: Sat, 20 Jul 2024 17:06:32 +0000
Message-ID: <326261.c2241217966@nixpkgs.nixlore.dev>
In-Reply-To: <326261@nixpkgs.nixlore.dev>
References: <326261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326261#issuecomment-2241217966
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix build .#optinix -L
error:
       … in the condition of the assert statement
         at /nix/store/f492a4iq50fqk2066xcg88rxpykgbad4-source/lib/customisation.nix:365:17:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/f492a4iq50fqk2066xcg88rxpykgbad4-source/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘optinix-0.1.1’ in /nix/store/f492a4iq50fqk2066xcg88rxpykgbad4-source/pkgs/by-name/op/optinix/package.nix:30 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           [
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
           [
             "x86_64-darwin"
             "i686-darwin"
             "aarch64-darwin"
             "armv7a-darwin"
           ]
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
~/C/N/nixpkgs > add-optinix +1 -1 [!] ✘  
```

I think there's an issue with you `meta.platforms`.
