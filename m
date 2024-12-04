From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: add support for multiple versions
Date: Wed, 04 Dec 2024 14:18:12 +0000
Message-ID: <357734.c2517568772@nixpkgs.nixlore.dev>
In-Reply-To: <357734@nixpkgs.nixlore.dev>
References: <357734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357734#issuecomment-2517568772
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No rebuild changes for 1.4, and 1.3 is insecure as expected.

aarch64-linux
```
❯ nom-build -A kanidm.passthru.tests.kanidm
Finished at 14:10:45 after 7s
/nix/store/a93igs4dv30nw9bbmqp5rc11k9vd6pag-vm-test-run-kanidm

❯ nom-build -A kanidm_1_4.passthru.tests.kanidm
Finished at 14:11:00 after 6s
/nix/store/a93igs4dv30nw9bbmqp5rc11k9vd6pag-vm-test-run-kanidm

❯ nom-build -A kanidm_1_3
error:
       … in the condition of the assert statement
         at /home/adam/git/nixpkgs/lib/customisation.nix:365:17:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'
         at /home/adam/git/nixpkgs/pkgs/stdenv/generic/check-meta.nix:507:7:
          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘kanidm-1.3.3’ in /home/adam/git/nixpkgs/pkgs/by-name/ka/kanidm/generic.nix:142 is marked as insecure, refusing to evaluate.


       Known issues:
        - kanidm 1.3.x has reached EOL as of 2024-12-01.

       Please upgrade by verifying `kanidmd domain upgrade-check` and setting `services.kanidm.package = pkgs.kanidm_1_4;`
       See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html


       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘kanidm-1.3.3’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "kanidm-1.3.3"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘kanidm-1.3.3’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "kanidm-1.3.3"
              ];
            }
┏━ 1 Errors: 
 ⋮ 
┃ 
┃        Please upgrade by verifying `kanidmd domain upgrade-check` and setting `services.kanidm.package = pkgs.kanidm_1_4;`
┃        See upgrade guide at https://kanidm.github.io/kanidm/master/server_updates.html
┃ 
┃ 
┃        You can install it anyway by allowing this package, using the
┃        following methods:
┃ 
┃        a) To temporarily allow all insecure packages, you can use an environment
┃           variable for a single invocation of the nix tools:
┃ 
┃             $ export NIXPKGS_ALLOW_INSECURE=1
┃ 
┃           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
┃                 then pass `--impure` in order to allow use of environment variables.
┃ 
┃        b) for `nixos-rebuild` you can add ‘kanidm-1.3.3’ to
┃           `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
┃           like so:
┃ 
┃             {
┃               nixpkgs.config.permittedInsecurePackages = [
┃                 "kanidm-1.3.3"
┃               ];
┃             }
┃ 
┃        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
┃           ‘kanidm-1.3.3’ to `permittedInsecurePackages` in
┃           ~/.config/nixpkgs/config.nix, like so:
┃ 
┃             {
┃               permittedInsecurePackages = [
┃                 "kanidm-1.3.3"
┃               ];
┃             }
┣━━━                                                            
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 14:17:26 after 0s
```
