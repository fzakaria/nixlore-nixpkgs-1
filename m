From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 04:20:14 +0000
Message-ID: <385143.rc1970881873@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970881873
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,81 @@
> [...]
> +      ${nixos-rebuild} list-generations ${upgradeFlag} ${toString flags}
> +
> +      ${lib.optionalString (cfg.desync != { }) ''
> +        # Upgrade the desync files
> +        exec ${upgradeDesyncsPkg}/bin/nixos-upgrade-desyncs
> +      ''}
> +    '';
> +  desyncFile = c: "/var/lib/nixos/desyncs/${lib.strings.escapeShellArg c}.nix";

Why `c`? Can we name it something more descriptive?
