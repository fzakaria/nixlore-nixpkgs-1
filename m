From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zen-browser: init at 1.23.4b
Date: Sun, 15 Dec 2024 15:39:27 +0000
Message-ID: <363992.c2543920995@nixpkgs.nixlore.dev>
In-Reply-To: <363992@nixpkgs.nixlore.dev>
References: <363992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363992#issuecomment-2543920995
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Working on darwin support, but a lot of libraries used that are linux based, is there an easier route of finding out what is using a linux thing directly.
>
> You could run `readelf -d </path/to/binary>`

But I can't build on my linux as it's not powerful enough, but I can with my darwin so I don't know what is using what.
And I keep getting these errors:
```
❯ nix build .#zen-browser
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'zen-browser-1.0.2-b.0'
         whose name attribute is located at /nix/store/wy2ya7b9lbz5rjd272ncd9nkqqgk90xd-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildCommand' of derivation 'zen-browser-1.0.2-b.0'
         at /nix/store/wy2ya7b9lbz5rjd272ncd9nkqqgk90xd-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:247:7:
          246|
          247|       buildCommand = ''
             |       ^
          248|         if [ ! -x "${browser}/bin/${applicationName}" ]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘systemd-minimal-libs-256.7’ in /nix/store/wy2ya7b9lbz5rjd272ncd9nkqqgk90xd-source/pkgs/os-specific/linux/systemd/default.nix:805 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "x86_64-linux"
           "loongarch64-linux"
           "m68k-linux"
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
         ]
         package.meta.badPlatforms = [
           {
             isStatic = true;
             parsed = { };
           }
         ]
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
