From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 04:15:11 +0000
Message-ID: <385143.rc1970878821@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970878821
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                  '';
> +
> +                  upgradeFailedScript = pkgs.runCommand "nixos-upgrade-failed-${name}" { } ''
> +                    #!/bin/sh
> +                    set -euo pipefail
> +
> +                    ${lib.optionalString (config.desyncAge >= config.maxDesyncAge) ''
> +                      echo "Did not get any successful build for ${name} in the past ${config.desyncAge} rebuilds!" >&2

```suggestion
                      echo "Did not get any successful build for ${name} in the past ${toString config.desyncAge} rebuilds!" >&2
```

`desyncAge` is an int, so it can't be interpolated into a string without first using `builtins.toString`.
