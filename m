From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: include extensions in postgresql upgrade script
Date: Mon, 24 Mar 2025 19:28:12 +0000
Message-ID: <392831.rc2010805548@nixpkgs.nixlore.dev>
In-Reply-To: <392831.patch.4867d68ec9e8@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev> <392831.patch.4867d68ec9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831#discussion_r2010805548
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -207,15 +207,17 @@ For an upgrade, a script like this can be used to simplify the process:
>        export NEWBIN="${newPostgres}/bin"
>  
>        export OLDDATA="${cfg.dataDir}"
> -      export OLDBIN="${cfg.package}/bin"
> +      export OLDBIN="${
> +          if cfg.extensions == [ ] then cfg.package else cfg.package.withPackages cfg.extensions
> +      }/bin"

IIUC, this should be the same?

```suggestion
      export OLDBIN="${cfg.finalPackage}/bin"
```
