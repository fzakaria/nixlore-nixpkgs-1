From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 04 Apr 2025 19:48:23 +0000
Message-ID: <385143.rc2029353780@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2027534674@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2027534674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2029353780
X-GitHub-Login: Ekleog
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

One day... one day we'll have [a $ operator](https://github.com/NixOS/nix/issues/1845). But I don't have enough energy to start a new RFC now so 🤷 

As for the question about pkgsFor and requireBuilds, they must take the package set as a parameter. The rationale here is, that the desync system will try bumping the channel, run these two functions, if everything builds fine then accept the new version, and if not actually desync from the channel.

Technically speaking they're always used with `requireBuilds (pkgsFor path)`, but I have `pkgsFor` into a separate option so that it can have the nixpkgs default, which should be more convenient in most cases.

Does that make sense to you?
