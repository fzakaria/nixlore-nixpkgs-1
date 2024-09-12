From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 12 Sep 2024 15:44:56 +0000
Message-ID: <332699.rc1757137948@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2300658126@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2300658126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1757137948
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,242 @@
> [...]
> +            };
> +          };
> +        };
> +      };
> +      default = { };
> +    };
> +    enableAccounts = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;

You used `with` in such a case elsewhere, you might want to do it consistently

```suggestion
      type = with lib.types; listOf path;
```
