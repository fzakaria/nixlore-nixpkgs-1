From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/postgresql: avoid errors with locale
Date: Sat, 05 Jul 2025 11:01:18 +0000
Message-ID: <417474.rc2187101259@nixpkgs.nixlore.dev>
In-Reply-To: <417474.rc2151673777@nixpkgs.nixlore.dev>
References: <417474@nixpkgs.nixlore.dev> <417474.rc2151673777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417474#discussion_r2187101259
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

In concrete terms, are you suggesting something like this?

```suggestion
      # Adjust if initdb was run with a different locale earlier.
      export LC_ALL=C.UTF-8
```
