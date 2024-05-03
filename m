From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: Do not run createdb.sh unless configured to setup the database
Date: Fri, 03 May 2024 20:05:50 +0000
Message-ID: <300090.rc1589680489@nixpkgs.nixlore.dev>
In-Reply-To: <300090.patch.8bb777ee3780@nixpkgs.nixlore.dev>
References: <300090@nixpkgs.nixlore.dev> <300090.patch.8bb777ee3780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300090#discussion_r1589680489
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -277,7 +277,11 @@ in {
>                ''export SMTP_USER_PWD="$(< $CREDENTIALS_DIRECTORY/SMTP_USER_PWD )"''}
> 
>              # setup
> -            ${cfg.package}/createdb.sh
> +            ${
> +              if cfg.database.postgres.setup

i would suggest `optionalString` here instead, but yeah this change looks right to me

@Ma27 - would you like to comment before merge?
