From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/postgresql: avoid errors with locale
Date: Tue, 17 Jun 2025 09:06:45 +0000
Message-ID: <417474.rc2151741193@nixpkgs.nixlore.dev>
In-Reply-To: <417474.rc2151673777@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev> <417474.rc2151673777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474#discussion_r2151741193
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -240,6 +240,8 @@ For an upgrade, a script like this can be used to simplify the process:
>        export OLDDATA="${cfg.dataDir}"
>        export OLDBIN="${cfg.finalPackage}/bin"
>  
> +      unset LANG LC_CTYPE LC_COLLATE LC_MESSAGES LC_MONETARY LC_NUMERIC LC_TIME LC_ADDRESS LC_IDENTIFICATION LC_MEASUREMENT LC_NAME LC_PAPER LC_TELEPHONE

Plausibly so. However, I think it is in any way good to ignore what can be ignored from the user's environment.
