From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron: pname seems wrong
Date: Wed, 15 Nov 2023 06:10:43 +0000
Message-ID: <267508.c1811864871@nixpkgs.nixlore.dev>
In-Reply-To: <267508@nixpkgs.nixlore.dev>
References: <267508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267508#issuecomment-1811864871
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried other unfree packages like `geogebra6`:
```
$ nix run nixpkgs/nixos-unstable#geogebra6
error:
       … in the condition of the assert statement

         at /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/lib/customisation.nix:247:17:

          246|     in commonAttrs // {
          247|       drvPath = assert condition; drv.drvPath;
             |                 ^
          248|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'

         at /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/stdenv/generic/check-meta.nix:446:7:

          445|       # or, alternatively, just output a warning message.
          446|       handled =
             |       ^
          447|         {

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘geogebra-6-0-794-0’ in /nix/store/0y446mjvwzrhv723jh0lpkaz9gw8jzbq-source/pkgs/applications/science/math/geogebra/geogebra6.nix:10 has an unfree license (‘geogebra’), refusing to evaluate.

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
             "geogebra"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

Looks like it is not working as intended. Not sure if there's anything I can do on my side, will check out soon
