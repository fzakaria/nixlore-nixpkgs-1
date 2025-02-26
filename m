From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 17:55:48 +0000
Message-ID: <385143.rc1972086288@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970859097@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970859097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972086288
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +                  Maximum number of rebuilds and switches that a specific nixpkgs version can stay alive.
> +
> +                  No limit if set to `null`.
> +
> +                  This defaults to `14` in order to avoid packages silently becoming infinitely old with
> +                  this module simply enabled.
> +                '';
> +                type = lib.types.nullOr lib.types.int;

Interesting, I hadn't known about it! As for having `0` meaning "no limit", in my opinion it's bad software design — 0 should mean 0 when it's used, and the legacy of it meaning "unlimited" should vanish as early as C hopefully will.

Anyway, I migrated it to a positive integer, thank you!
