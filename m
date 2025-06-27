From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/postgresql: avoid errors with locale
Date: Fri, 27 Jun 2025 16:28:13 +0000
Message-ID: <417474.rc2172402458@nixpkgs.nixlore.dev>
In-Reply-To: <417474.rc2151673777@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev> <417474.rc2151673777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474#discussion_r2172402458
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

Hmm... so there's another aspect to take into account: what if people actually need a setup with a custom locale that isn't `C`?

Using this script would make them end up with a differently configured DB on an upgrade, even though they might've configured the system to whatever locale they want globally. I'm beginning to wonder if this is actually expected behavior: if the locale settings are misconfigured for whatever reason, postgres complains loudly and it's up to the operator to apply a fix.

If these are set up correctly, postgresql may as well pick them up.

wdyt?
