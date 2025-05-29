From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 17:43:50 +0000
Message-ID: <410912.rc2114452241@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2114295376@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2114295376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114452241
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +96,67 @@ let
> [...]
> +    if (v == null) then
> +      ""
> +    else if isInt v then
> +      toOption indent n (toString v)
> +    else if isBool v then
> +      toOption indent n (yesOrNo v)
> +    else if isString v then
> +      toOption indent n v

I added that derivation check to make sure the parser didn't descend into the attrs of a derivation, but yes - handling paths as well is definitely a good idea
