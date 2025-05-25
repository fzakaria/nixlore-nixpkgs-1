From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 23:23:35 +0000
Message-ID: <388463.rc2106335138@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106335138
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -272,22 +210,147 @@ let
> [...]
> +                ++ [
> +                  (listOf (oneOf atom))
> +                ]
> +              )
> +            );
> +          in
> +          settingsType;
> +      };

> As you can see, there's still a problem in that sections defined in a list do not correctly get their type/name assigned. I'll see if I can come up with anything to handle this.

This is because your submodule is using `name`, which is only set when using `attrsOf`; i.e., it isn't set when the submodule is the elemType of a `listOf` type.[^1]

Rather than allowing `listOf section`, it'd need to be something like `listOf (attrsOf section)`, since you need the attrnames for parsing your section name/titles.

I replied to the _rest_ of your comment in https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908150853

[^1]: OK, it is set. But it is set to a generated string that describes the index in the list.
