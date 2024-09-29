From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: escape initdbArgs
Date: Sun, 29 Sep 2024 19:02:55 +0000
Message-ID: <345341.rc1780128268@nixpkgs.nixlore.dev>
In-Reply-To: <345341.patch.11d1f8776c7b@nixpkgs.nixlore.dev>
References: <345341@nixpkgs.nixlore.dev> <345341.patch.11d1f8776c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345341#discussion_r1780128268
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -211,7 +211,7 @@ For an upgrade, a script like this can be used to simplify the process:
>  
>        install -d -m 0700 -o postgres -g postgres "$NEWDATA"
>        cd "$NEWDATA"
> -      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA" ${builtins.concatStringsSep " " cfg.initdbArgs}
> +      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA" ${escapeShellArgs cfg.initdbArgs}

Does this need to be like this?

```suggestion
      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA" ${lib.escapeShellArgs cfg.initdbArgs}
```
