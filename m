From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Mon, 15 Jan 2024 18:10:39 +0000
Message-ID: <281001.rc1452651322@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1451824477@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1451824477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1452651322
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -376,6 +367,26 @@ in
> [...]
> +      # types.str does not coerce from packages, like `sievePipeBinScriptDirectory`.
> +      type = types.attrsOf (types.oneOf [ types.str types.package ]);
> +      default = {};
> +      example = literalExpression ''
> +        {
> +          sieve = "file:~/sieve;active=~/.dovecot.sieve";
> +        }
> +      '';

I think this is kind of weird to have inconsistency on this in the file, see:
```
      example = literalExpression ''
        {
          Spam = { specialUse = "Junk"; auto = "create"; };
        }
      '';
```

I did it for the list, but it's weird to do it for the attribute set. What's the harm?
