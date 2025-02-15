From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weblate: improve smtp setup; make local postgresql optional; fix
Date: Sat, 15 Feb 2025 13:38:20 +0000
Message-ID: <367522.rc1957119352@nixpkgs.nixlore.dev>
In-Reply-To: <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
References: <367522@nixpkgs.nixlore.dev> <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367522#discussion_r1957119352
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -166,6 +168,15 @@ in
> [...]
>        };
>  
> +      configurePostgresql = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          Whether to enable and configure a local PostgreSQL server by creating a user and database for weblate.
> +          The default `settings` reference this database, if you disable this option you must provide a database URL.

```suggestion
          The default `settings` reference this database, if you disable this option you must provide a database URL in `extraConfig`.
```

This should hint the user on where to put the database URL.
