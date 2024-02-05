From: "marcofeltmann" <marcofeltmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinygo
Date: Mon, 05 Feb 2024 21:07:44 +0000
Message-ID: <286566.c1928095599@nixpkgs.nixlore.dev>
In-Reply-To: <286566@nixpkgs.nixlore.dev>
References: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566#issuecomment-1928095599
X-GitHub-Login: marcofeltmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat finished my own first private nixpkg and NixOS module today, so I'm stumbling around that issue on my own for a minute or two.

If I follow the suggestion about `Did you mean "wasilibc"?` it still won't build via `nix-build`, but for a different reason:
```
♥ nix-build -E 'with import <nixpkgs> {}; callPackage /code/world/nixpkgs/pkgs/development/compilers/tinygo/default.nix {}'
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'tinygo-0.30.0'
         whose name attribute is located at /nix/store/himbcd8dmkdwfd14vbnsasafhl3yxl5v-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:352:7

       … while evaluating attribute 'configurePhase' of derivation 'tinygo-0.30.0'

         at /nix/store/himbcd8dmkdwfd14vbnsasafhl3yxl5v-nixos/nixos/pkgs/build-support/go/module.nix:162:5:

          161|
          162|     configurePhase = args.configurePhase or (''
             |     ^
          163|       runHook preConfigure

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘wasilibc-21’ in /nix/store/himbcd8dmkdwfd14vbnsasafhl3yxl5v-nixos/nixos/pkgs/development/libraries/wasilibc/default.nix:62 is not available on the requested hostPlatform:
         hostPlatform.config = "x86_64-unknown-linux-gnu"
         package.meta.platforms = [
           "wasm64-wasi"
           "wasm32-wasi"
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
Allowing unsupported system will lead to later assertion errors in the mentioned `wasilibc` package.

If you could give me a hint on how to reproducably build the `tinygo` pkg locally I'd love to investigate further. :smile_cat:
