From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 26 May 2025 00:21:59 +0000
Message-ID: <388463.rc2106352571@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2094143437@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2094143437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2106352571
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

Fixed it. Updated https://github.com/2xsaiko/nixpkgs/commit/push-nplnzxkytsqp.

It can't be listOf attrsOf, since there is already an outer attrsOf:

```
{ # attrsOf
  foo = 1;
  bar = [ # listOf
    { # attrsOf
      "???" = {options...};
    }
  ];

  # instead of
  bar = [{options...}];
}
```

But yeah, turns out not to be an issue with a slightly modified option type.
