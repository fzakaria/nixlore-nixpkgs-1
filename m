From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Sun, 14 Jan 2024 20:44:58 +0000
Message-ID: <281001.rc1451800223@nixpkgs.nixlore.dev>
In-Reply-To: <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev> <281001.patch.3cb78237388c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#discussion_r1451800223
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -405,14 +394,16 @@ in
> [...]
> 
>                This has no effect on the user script, which is always executed no matter the cause.
>              '';
> -            example = "COPY";
> -            type = types.nullOr (types.enum [ "APPEND" "COPY" "FLAG" ]);
> +            example = literalExpression ''
> +              [ "COPY" "APPEND" ]
> +            '';

```suggestion
            example = [ "COPY" "APPEND" ];
```
