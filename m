From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 19:41:44 +0000
Message-ID: <410912.rc2107797874@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2107669499@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2107669499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107797874
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +93,64 @@ let
> [...]
> +    else if isDerivation v then
> +      # when encountering a derivation, just use the output path instead of looping over it like a regular attrs
> +      toOption indent n v
> +    else if isAttrs v then
> +      let
> +        # Use the first component of the attr name as the section type, and the
> +        # rest if present as the section name
> +        splits = lib.elemAt (lib.elemAt (lib.split "^([^ ]+)( +(.+))?$" n) 1);

Where are you seeing that? It was doing that in the first version, I already complained about that :P

I just saw that this takes the second group and then uses removePrefix below instead of just taking the third group, is that what you mean?

(Either way, your version using match is a lot better because it doesn't return as complicated of a structure and also the regex is simpler, but this should go away anyway since it's doing the same as the code in the option declaration below. The regex there should probably get the 1-or-more space matches though!)
