From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Tue, 19 Aug 2025 14:08:41 +0000
Message-ID: <416165.rc2285398046@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.e962dc508fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2285398046
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
> @@ -0,0 +1,605 @@
> [...]
> +                        0
> +                        1
> +                        2
> +                        3
> +                        4
> +                        5
> +                      ]
> +                    );

What about something like this (image the correct indentation):

```suggestion
type =
let
  enum_values = {
    "none" = 0;
    "api (add nzbs)" = 1;
    "api (no config)" = 2;
    "api (full)" = 3;
    "api+web (auth needed)" = 4;
    "api+web (locally no auth)" = 5;
  };
in
types.coercedTo
  (types.enum (lib.attrNames enum_values))
  (val: enum_values.${name})
  (types.enum (lib.attrValues enum_values));
```
