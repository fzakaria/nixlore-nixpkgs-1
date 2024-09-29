From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: use initdbArgs in example postgresql upgrade script
Date: Sun, 29 Sep 2024 18:38:45 +0000
Message-ID: <302823.rc1780106277@nixpkgs.nixlore.dev>
In-Reply-To: <302823.patch.a3184ef2bfd7@nixpkgs.nixlore.dev>
References: <302823@nixpkgs.nixlore.dev> <302823.patch.a3184ef2bfd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302823#discussion_r1780106277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -205,12 +206,12 @@ For an upgrade, a script like this can be used to simplify the process:
> [...]
> -      export OLDBIN="${config.services.postgresql.package}/bin"
> +      export OLDDATA="${cfg.dataDir}"
> +      export OLDBIN="${cfg.package}/bin"
>  
>        install -d -m 0700 -o postgres -g postgres "$NEWDATA"
>        cd "$NEWDATA"
> -      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA"
> +      sudo -u postgres $NEWBIN/initdb -D "$NEWDATA" ${builtins.concatStringsSep " " cfg.initdbArgs}

I'm a little surprised this isn't `escapeShellArgs`, but since it's the same in the module, I'll leave it as-is. Will fix it up in a follow-up PR.
