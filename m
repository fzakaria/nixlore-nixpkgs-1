From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Sun, 12 Apr 2026 12:33:53 +0000
Message-ID: <368234.rc3069458312@nixpkgs.nixlore.dev>
In-Reply-To: <368234.rc1903168303@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev> <368234.rc1903168303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#discussion_r3069458312
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -402,6 +413,7 @@ in
>                EnvironmentFile = backup.environmentFile;
>              };
>          }
> +        // lib.optionalAttrs (backup.unitConfig != null) backup.unitConfig

If the user were to define `preStart` in `unitConfig` and also `backupPrepareCommand`, `backupPrepareCommand` would override the one in unitConfig because it comes after. Using `mkMerge` would merge the `preStart` value.

Did you accidentally drop the `mkMerge` during rebase?

Thanks for the PR btw, I have been waiting for this for quite a while!

reproducer
Copy the following snippet to nixpkgs and run `nix-instantiate --eval --raw ./test.nix -A test.config.systemd.services.restic-backups-example.preStart` to see the clobbering.
```nix
let
  pkgs = import <nixpkgs> { };
  evalConfig = import ./nixos/lib/eval-config.nix;
in
{
  test = evalConfig {
    inherit pkgs;
    modules = [

      (
        { config, ... }:
        {
          services.restic.backups = {
            "example" = {
              unitConfig = {
                preStart = ''
                  This comes from unitConfig's preStart.
                '';
              };
              backupPrepareCommand = ''
                This comes from backupPrepareCommand.
              '';
            };
          };
        }
      )

    ];
  };
}
```
