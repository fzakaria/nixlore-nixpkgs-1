From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 13:57:55 +0000
Message-ID: <410912.rc2107414260@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107414260
X-GitHub-Login: dblsaiko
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

Since you add null here, I suppose I have to ask: what is the difference between a value of null and []?

Maybe we should disallow values of [] since it's ambiguous: it could either be intended as "0 sections" or "a list of 0 values", where the expected outcome is different (either nothing, or "key = "). And make people use either null or "" instead, depending on what they want to achieve.

(From what it looks right now, it does seem like what happens is [] formats like a list of 0 values.)

Maybe also not disallow [] because it's more annoying and just leave it as is.
