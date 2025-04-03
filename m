From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 03 Apr 2025 18:26:35 +0000
Message-ID: <385143.rc2027534674@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2027534674
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +253,251 @@ in
> [...]
> +                  pkgs = config.pkgsFor desync.path;
> +
> +                  desyncUpgradeScript = pkgs.runCommand "nixos-desync-${name}" { } ''
> +                    #!/bin/sh
> +                    set -euo pipefail
> +
> +                    # Force dependencies on `requireBuilds`
> +                    # ${lib.concatStringsSep " " (config.requireBuilds (config.pkgsFor (config.defaultPath)))}

Up to you, but sometimes these deeply nested function applications can be easier to read as a pipe:

```suggestion
                    # ${lib.pipe config.defaultPath [
                      config.pkgsFor
                      config.requireBuilds
                      (lib.concatStringsSep " ")
                    ]}
```

Reading it again makes me question whether `pkgsFor` and `requireBuilds` are actually functions, though? Just based on their naming convention, I would assume `requireBuilds` is a boolean, and `pkgsFor` is either a map/dict attrset or a function of type `desync -> nixpkgs-instance`.
