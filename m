From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Restic: add unitConfig option
Date: Fri, 05 Jun 2026 20:31:03 +0000
Message-ID: <368234.c4635289080@nixpkgs.nixlore.dev>
In-Reply-To: <368234@nixpkgs.nixlore.dev>
References: <368234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368234#issuecomment-4635289080
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I left a comment in the `//` usage but it was marked as resolved, so I suppose you didn't see it (also GitHub got me with their UI with the submit review system :/).

---

You should use `mkMerge`. Did you accidentally drop the `mkMerge` during rebase?

If the user were to define `preStart` in `unitConfig` and also `backupPrepareCommand`, `backupPrepareCommand` would override the `preStart` in `unitConfig` because it comes after.

reproducer
Copy the following snippet to nixpkgs and run `nix-instantiate --eval --raw ./test.nix -A test.config.systemd.services.restic-backups-example.preStart` to see the clobbering.

It will evaluate to "This comes from unitConfig's preStart."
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
Thanks for the PR, I have been waiting for this for quite a while!
