From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 27 Feb 2025 12:07:51 +0000
Message-ID: <385143.rc1973452636@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1973452636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,84 @@
> [...]
> +        # Upgrade the desync files
> +        exec ${upgradeDesyncsPkg}/bin/nixos-upgrade-desyncs
> +      ''}
> +    '';
> +  desyncFile = desyncId: "/var/lib/nixos/desyncs/${lib.strings.escapeShellArg desyncId}.nix";
> +  upgradeDesyncsPkg = pkgs.writeScriptBin "nixos-upgrade-desyncs" ''
> +    #!/bin/sh
> +    set -euo pipefail

```suggestion
  upgradeDesyncsPkg = pkgs.writeShellScriptBin "nixos-upgrade-desyncs" ''
    set -euo pipefail
```
