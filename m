From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 16:50:46 +0000
Message-ID: <410912.rc2114361851@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114296382@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114296382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114361851
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +96,67 @@ let
> [...]
> +    else if isInt v then
> +      toOption indent n (toString v)
> +    else if isBool v then
> +      toOption indent n (yesOrNo v)
> +    else if isString v then
> +      toOption indent n v
> +    else if isList v then
> +      if (all (b: b) (map isString v)) then

Ah, I see the option type uses `nonEmptyListOf`. So if `v == []` is checked it'd just be a sanity check.
