From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 17:57:38 +0000
Message-ID: <276866.rc1453779685@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453779685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +                description = "Group for the backup job.";
> +              };
> +
> +              preHook = mkOption {
> +                type = lines;
> +                default = "";
> +                description = "Commands to run before `bupstash put`.";
> +              };

Rich option definitions with real-world examples and good description are important parts of the interface design.

```suggestion
              preHook = mkOption {
                type = lines;
                default = "";
                example = literalExpression ''\
                  # https://openzfs.github.io/openzfs-docs/man/8/zfs-snapshot.8.html
                  ''${config.boot.zfs.package}/bin/zfs snapshot -r pool/state@backup
                '';
                description = ''
                  Commands that are run before the put job is run. Executed with root permissions.

                  Useful to create snapshots and perform other preparations.
                '';
              };
```
