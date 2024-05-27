From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Mon, 27 May 2024 22:18:19 +0000
Message-ID: <314798.rc1616413704@nixpkgs.nixlore.dev>
In-Reply-To: <314798.rc1615142791@nixpkgs.nixlore.dev>
References: <314798@nixpkgs.nixlore.dev> <314798.rc1615142791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314798#discussion_r1616413704
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -109,9 +116,11 @@ in
> [...]
>            - `nix-instantiate --eval --expr '(import <nixpkgs> {}).healthchecks.secrets'`
>            - or `nix eval 'nixpkgs#healthchecks.secrets'` if the flake support has been enabled.
> +
> +        If the same variable is set in both `settings` and `settingsFile` the value from `settingsFile` has priority.
>        '';
>        type = types.submodule (settings: {
> -        freeformType = types.attrsOf types.str;
> +        freeformType = types.attrsOf (types.nullOr types.str);

Removed the change as suggested.
The script issue from [#314173 (comment)](https://github.com/NixOS/nixpkgs/pull/314173#discussion_r1613159749) is fixed by line 133 where `settings.SECRET_KEY_FILE` can still be set as null.
