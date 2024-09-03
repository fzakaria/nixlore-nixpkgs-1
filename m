From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases.*.withOptions
Date: Tue, 03 Sep 2024 10:54:54 +0000
Message-ID: <339195.rc1741853872@nixpkgs.nixlore.dev>
In-Reply-To: <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
References: <339195@nixpkgs.nixlore.dev> <339195.patch.6ca042d09db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339195#discussion_r1741853872
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -155,7 +156,33 @@ in
> [...]
> +                locale = "en_US.UTF-8";
> +                lc_collate = "en_US.UTF-8";
> +                lc_ctype = "en_US.UTF-8";
> +              };
> +              default = {};
> +            };
> +          };
> +        })]);

Using `apply`:

```suggestion
        })]);
        apply = value: if builtins.isString value then { name = value; withOptions = {}; } else value;
```
