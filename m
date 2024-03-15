From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support `electron` on `x86_64-darwin`
Date: Fri, 15 Mar 2024 13:56:26 +0000
Message-ID: <296156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296156
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Given that `electron-bin` is available all platforms, is it possible to do the same regarding the non-binary version? 

I wasn't sure if I should open the issue as a package request or bug report.

```log
$ nix-env -i electron
installing 'electron-29.1.2'
error:
       … in the condition of the assert statement
         at /nix/store/iy9abyldmg157mynsfkf6lybpkxpcsv2-nixpkgs/nixpkgs/lib/customisation.nix:268:17:
          267|     in commonAttrs // {
          268|       drvPath = assert condition; drv.drvPath;
             |                 ^
          269|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/iy9abyldmg157mynsfkf6lybpkxpcsv2-nixpkgs/nixpkgs/pkgs/stdenv/generic/check-meta.nix:490:7:
          489|       # or, alternatively, just output a warning message.
          490|       handled =
             |       ^
          491|         (

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘electron-29.1.2’ in /nix/store/iy9abyldmg157mynsfkf6lybpkxpcsv2-nixpkgs/nixpkgs/pkgs/development/tools/electron/common.nix:215 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-apple-darwin"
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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296156
