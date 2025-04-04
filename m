From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 04 Apr 2025 20:01:29 +0000
Message-ID: <385143.rc2029366283@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027534674@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027534674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2029366283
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

> One day... one day we'll have [a $ operator](https://github.com/NixOS/nix/issues/1845).

We are at least [getting](https://github.com/NixOS/rfcs/pull/148) a `|>` pipe operator :tada:
