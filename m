From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Mon, 26 May 2025 13:59:48 +0000
Message-ID: <410912.rc2107417346@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2107417346
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -75,260 +86,71 @@ let
> [...]
> +      toOption indent n v
> +    else if isAttrs v then
> +      let
> +        # Use the first component of the attr name as the section type, and the
> +        # rest if present as the section name
> +        splits = lib.elemAt (lib.elemAt (lib.split "^([^ ]+)( +(.+))?$" n) 1);
> +        sectionType = if v ? section && v.section ? type then v.section.type else splits 0;
> +        sectionName = if v ? section && v.section ? name then v.section.name else splits 1;

Don't repeat the attr name parsing code, keep it in one place.
