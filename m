From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Sun, 26 May 2024 09:34:56 +0000
Message-ID: <314798.rc1615142791@nixpkgs.nixlore.dev>
In-Reply-To: <314798.patch.3f0bd8ab85bf@nixpkgs.nixlore.dev>
References: <314798@nixpkgs.nixlore.dev> <314798.patch.3f0bd8ab85bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314798#discussion_r1615142791
X-GitHub-Login: SuperSandro2000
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

This should also already allow {} which is a bit better than null.
