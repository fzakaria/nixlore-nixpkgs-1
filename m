From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 20 May 2025 20:21:58 +0000
Message-ID: <388463.rc2098803150@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2098803150
X-GitHub-Login: Jappie3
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

> Somewhere here the section.type/name options should be defined. Wasn't this there before?

it's been a while so I don't remember the exact details, but I tried and couldn't get it to work - lots of infrec too, though `lazyAttrsOf` solved most of that

is there an obvious benefit to defining `section.type` & `section.name` here as options?
