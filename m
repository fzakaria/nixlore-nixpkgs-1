From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Sun, 15 Jun 2025 08:31:18 +0000
Message-ID: <414965.rc2147491684@nixpkgs.nixlore.dev>
In-Reply-To: <414965.rc2139564471@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev> <414965.rc2139564471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#discussion_r2147491684
X-GitHub-Login: Izorkin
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

The setting will be activated if any of these parameters are active. If both parameters are active, gitea seems to ignore the `PASSWD` parameter - the e-mail sends normally.
