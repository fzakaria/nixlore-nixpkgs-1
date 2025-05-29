From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 16:15:32 +0000
Message-ID: <410912.rc2114295376@nixpkgs.nixlore.dev>
In-Reply-To: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2114295376
X-GitHub-Login: MattSturgeon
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

Should probably also handle paths and derivations?


```nix
else if isPath v || isDerivation v then
  toOption indent n "${v}" # copy to store
```

Or copy-to-store and recurse to use the `isString` case:

```nix
else if isPath v || isDerivation v then
  formatKeyValue indent n "${v}" # copy to store
```
