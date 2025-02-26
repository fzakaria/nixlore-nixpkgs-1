From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 17:58:03 +0000
Message-ID: <385143.rc1972091728@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970860455@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970860455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972091728
X-GitHub-Login: Ekleog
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

Interesting, I've never looked in details in what the semantics are here — applied with both flags in both cases, hopefully everything will work fine :)
