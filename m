From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 20:31:51 +0000
Message-ID: <410912.rc2107830941@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107414260@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107414260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107830941
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -401,18 +283,104 @@ in
> [...]
> +                  };
> +                };
> +              };
> +              freeformType = attrsOf valueType;
> +            }
> +          );
> +          valueType =
> +            nullOr (oneOf [

seems like with the current version of this code, `test = [];` is parsed to `test =`

I don't see why anyone would want an empty list as dovecot config value - if they want to create something like `foo = ` they can use an empty string I think - so using `types.nonEmptyListOf primitiveType` sounds like a good idea
