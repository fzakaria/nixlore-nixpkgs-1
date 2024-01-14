From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 21:14:10 +0000
Message-ID: <281001.rc1451804262@nixpkgs.nixlore.dev>
In-Reply-To: <281001.rc1451798650@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.rc1451798650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451804262
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -473,6 +468,17 @@ in
> [...]
> +        type = types.attrsOf types.anything;
> +        default = {};
> +        example = literalExpression ''
> +          {
> +            sieve = "file:~/sieve;active=~/.dovecot.sieve";
> +          }
> +        '';
> +        description = "Any extra settings to the dovecot2's sieve plugin, e.g. `sieve`, `sieve_default`, etc.";

I tried something, let me know, @2xsaiko, it's ideal to land this quickly otherwise we will break a lot of Dovecot2 setup out there :).
