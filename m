From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Tue, 01 Jul 2025 15:06:39 +0000
Message-ID: <410912.rc2177856517@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2177856517
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,121 +98,68 @@ let
> [...]
> -      special_use = \${toString mailbox.specialUse}
> -    ''
> -    + "}";
> +        map (formatKeyValue indent n) v
> +    else if isPath v || isDerivation v then
> +      # paths -> copy to store
> +      # derivations -> just use output path instead of looping over the attrs
> +      toOption indent n v

I'm not keen on how the "copy-to-store and stringify" action isn't done _here_ but is instead handled within `toOption`.

If anyone ever refactored `toOption` to not use ${interpolation}, this would break.

I'd suggest either adding a comment to `toOption` so that it is explicit that we need to copy paths to store, or do it explicitly here:

```suggestion
      # paths -> copy to store
      # derivations -> just use output path instead of looping over the attrs
      toOption indent n "${v}"
```
