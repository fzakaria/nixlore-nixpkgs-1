From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Tue, 03 Dec 2024 18:09:58 +0000
Message-ID: <356796.rc1868190025@nixpkgs.nixlore.dev>
In-Reply-To: <356796.rc1866590670@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.rc1866590670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1868190025
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -42,22 +51,55 @@ in
> [...]
> +                  type = types.enum [
> +                    "disable"
> +                    "complain"
> +                    "enforce"
> +                  ];
> +                  # should enforce really be the default?
> +                  # the docs state that this should only be used once one is REALLY sure nothing's gonna break
> +                  default = "enforce";

I put `default = "enforce";` because this was default before this PR.
The problem is, setting a different default would mean behavior would *silently* change in the background, i do not believe this is a good idea.
Not setting a default would mean existing configs relying on an old default would at least *fail loud*. However, it stands to reason this would actively break even more configs that would otherwise just silently use the new implementation with the old effective behavior.
