From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: escape initdbArgs
Date: Sun, 29 Sep 2024 19:03:37 +0000
Message-ID: <345341.rc1780130228@nixpkgs.nixlore.dev>
In-Reply-To: <345341.rc1780128268@nixpkgs.nixlore.dev>
References: <345341@nixpkgs.nixlore.dev> <345341.rc1780128268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345341#discussion_r1780130228
X-GitHub-Login: Ma27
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

Good catch, thanks
