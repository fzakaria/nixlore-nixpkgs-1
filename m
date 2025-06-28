From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/postgresql: avoid errors with locale
Date: Sat, 28 Jun 2025 12:28:31 +0000
Message-ID: <417474.rc2173228770@nixpkgs.nixlore.dev>
In-Reply-To: <417474.rc2151673777@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev> <417474.rc2151673777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474#discussion_r2173228770
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -240,6 +240,8 @@ For an upgrade, a script like this can be used to simplify the process:
>        export OLDDATA="${cfg.dataDir}"
>        export OLDBIN="${cfg.finalPackage}/bin"
>  
> +      unset LANG LC_CTYPE LC_COLLATE LC_MESSAGES LC_MONETARY LC_NUMERIC LC_TIME LC_ADDRESS LC_IDENTIFICATION LC_MEASUREMENT LC_NAME LC_PAPER LC_TELEPHONE

Hmmm... I don't know. I'd argue, that running `initdb` with anything else than C / POSIX / C.UTF-8 is.. bad, very bad, in practice. Yes the upgrade script must match what you initially did - but you should really never do something else. Note that this is only the default collation etc. - you can still use other collations for sorting if you need to. But it should *never* be the default, this only leads to all kinds of problems.

I'd feel more like doing something like this:
- Force it to `C` (or `C.UTF-8`, not sure whether that makes a difference or is needed) for regular `initdb` in the module.
- Add the same to the upgrade script.
- Add a comment above the line in the upgrade script to say "adjust if initdb was previously called differently".

TLDR: Using sane defaults going forward, while making it easy for those with non-defaults to keep going.
