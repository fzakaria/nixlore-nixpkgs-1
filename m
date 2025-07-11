From: "bryce-hoehn" <bryce-hoehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onlyoffice-desktopeditors: aarch64-linux support
Date: Fri, 11 Jul 2025 18:25:11 +0000
Message-ID: <424380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424380
X-GitHub-Login: bryce-hoehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the onlyoffice-desktopeditors package only supports x86_64-linux. I don't see any official arm builds on the onlyoffice github, but I would assume it's possible to build since the code is open source and they have official builds for apple silicon.

Here are the relevant logs for when I attempted to install onlyoffice on my Asahi Linux Macbook:
```
$ nix-shell -p onlyoffice-desktopeditors
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source/pkgs/stdenv/generic/make-derivation.nix:523:13:
          522|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          523|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          524|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘onlyoffice-desktopeditors-9.0.0’ in /nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix:185 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-unknown-linux-gnu"
         package.meta.platforms = [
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

$ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

$ nix-shell -p onlyoffice-desktopeditors

[nix-shell:~]$ onlyoffice-desktopeditors
/nix/store/38d30adi78sr3jrr9szm7l7xbr625l8h-onlyoffice-desktopeditors-9.0.0/bin/.onlyoffice-desktopeditors-wrapped: line 326: /nix/store/38d30adi78sr3jrr9szm7l7xbr625l8h-onlyoffice-desktopeditors-9.0.0/share/desktopeditors/DesktopEditors: cannot execute binary file: Exec format error
/nix/store/38d30adi78sr3jrr9szm7l7xbr625l8h-onlyoffice-desktopeditors-9.0.0/bin/.onlyoffice-desktopeditors-wrapped: line 326: /nix/store/38d30adi78sr3jrr9szm7l7xbr625l8h-onlyoffice-desktopeditors-9.0.0/share/desktopeditors/DesktopEditors: Success
```
And my system info:
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"apple-silicon-support, nixos"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/424380
