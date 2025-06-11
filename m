From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Wed, 11 Jun 2025 08:45:40 +0000
Message-ID: <414965.rc2139564471@nixpkgs.nixlore.dev>
In-Reply-To: <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev> <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#discussion_r2139564471
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -638,9 +649,15 @@ in
>            })
>          ]);
>  
> -        mailer = mkIf (cfg.mailerPasswordFile != null) {
> -          PASSWD = "#mailerpass#";
> -        };
> +        mailer = mkIf ((cfg.mailerPasswordFile != null) || cfg.mailerUseSendmail) (mkMerge [

Does this mkIf do anything? If neither condition is true, none of the inner mkIfs will be included anyway, right?
