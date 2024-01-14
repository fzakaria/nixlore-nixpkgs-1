From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 20:32:21 +0000
Message-ID: <281001.rc1451798650@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451798650
X-GitHub-Login: dblsaiko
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

```suggestion
        description = "Any extra plugin settings, e.g. `sieve`, `sieve_default`, etc.";
```

From what I can tell, the plugin block receives settings for any plugin, and I think it doesn't even matter if you put settings for different plugins into different plugin blocks or mix them. It would probably be better to move this out of sieve and make it "general purpose".
