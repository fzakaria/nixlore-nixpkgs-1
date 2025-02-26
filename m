From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 03:50:54 +0000
Message-ID: <385143.rc1970860455@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970860455
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +              };
> +
> +              # Internal options and configuration, to make this work
> +              options.desyncUpgradeScript = lib.mkOption {
> +                # Derivation called to upgrade the desync files.
> +                # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
> +                readOnly = true;
> +                visible = false;

```suggestion
                internal = true;
```

Better to use `internal` than `visible`, if that's the reason it shouldn't go in the docs.

Same for `upgradeFailedScript`

(For submodule options you may need to use _both_ internal and visible though)
