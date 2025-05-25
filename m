From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sun, 25 May 2025 22:48:47 +0000
Message-ID: <388463.rc2106327182@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106327182
X-GitHub-Login: dblsaiko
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

I looked at this a bit more, I fixed the infrec, I was just missing an attrsOf as part of the submodule. (I've updated the change above)

Demo with the example options: https://gist.github.com/2xsaiko/383183236f8fffdc815e676da483bd6b

As you can see, there's still a problem in that sections defined in a list do not correctly get their type/name assigned. I'll see if I can come up with anything to handle this.

@MattSturgeon I see you already came up with most of the same structure as in this issue as well, nice! I've think I've already said somewhere above why I'm not a fan of the nested attrsets for sections (it's super ambiguous to parse for one), and I'm also not a fan of the functions in your third example for much of the same reasons as you already said. I think parsing the attrset names by delimiter is the best option for now. Most importantly it keeps the structure the same/flat.
