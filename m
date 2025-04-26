From: "jeanlucthumm" <jeanlucthumm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.spacy: Broken compilation
Date: Sat, 26 Apr 2025 18:23:39 +0000
Message-ID: <402089.c2832506924@nixpkgs.nixlore.dev>
In-Reply-To: <402089@nixpkgs.nixlore.dev>
References: <402089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402089#issuecomment-2832506924
X-GitHub-Login: jeanlucthumm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taha-yassine Tagging you since this is also relevant to `aider-chat-full`:
```sh
nix-shell -p aider-chat-full
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source/pkgs/stdenv/generic/make-derivation.nix:438:13

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source/pkgs/stdenv/generic/make-derivation.nix:493:13:
          492|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          493|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          494|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-spacy-3.8.5’ in /nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source/pkgs/development/python-modules/spacy/default.nix:141 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
