From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 17:09:37 +0000
Message-ID: <410912.rc2107665993@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107414260@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107414260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107665993
X-GitHub-Login: MattSturgeon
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

> Maybe we should disallow values of [] since it's ambiguous

IIRC there's a `types.nonEmptyListOf` or something.
