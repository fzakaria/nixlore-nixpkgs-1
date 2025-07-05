From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/postgresql: avoid errors with locale
Date: Sat, 05 Jul 2025 09:37:45 +0000
Message-ID: <417474.rc2187023838@nixpkgs.nixlore.dev>
In-Reply-To: <417474.rc2151673777@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev> <417474.rc2151673777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474#discussion_r2187023838
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -240,6 +240,8 @@ For an upgrade, a script like this can be used to simplify the process:
>        export OLDDATA="${cfg.dataDir}"
>        export OLDBIN="${cfg.finalPackage}/bin"
>  
> +      unset LANG LC_CTYPE LC_COLLATE LC_MESSAGES LC_MONETARY LC_NUMERIC LC_TIME LC_ADDRESS LC_IDENTIFICATION LC_MEASUREMENT LC_NAME LC_PAPER LC_TELEPHONE

I agree on non-C locales in postgres being bad.
My point is that this is a supported setup (and possible to do on NixOS) and I think it's not surprising if people are referring to our docs exclusively on how to upgrade.

However, I noticed a different flaw in my reasoning: when specifying locales via the i18n module, the session vars are affected, but not the global systemd environment. In other words, unless you change it yourself, your services will run with C as locale AFAIU which means that the initdb we do in postgresql.service is actually done with this.

Sorry for missing this, I agree on the reasonable-default argument then and we should do something then. While I'd prefer to do the LC_ALL approach (for being less verbose -- assuming I'm not missing a reason why this doesn't work).

My point still stands however: I'd suggest to add some warning box mentioning that this assumes `C` as locale and you'll need to adapt the script yourself for other setups. Given the reasoning above, I think it's reasonable to expect people to be aware if they set up postgres with special locale settings.
