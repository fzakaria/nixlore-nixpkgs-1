From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: include extensions in postgresql upgrade script
Date: Tue, 25 Mar 2025 06:59:25 +0000
Message-ID: <392831.rc2011445567@nixpkgs.nixlore.dev>
In-Reply-To: <392831.rc2010805548@nixpkgs.nixlore.dev>
References: <392831@nixpkgs.nixlore.dev> <392831.rc2010805548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392831#discussion_r2011445567
X-GitHub-Login: kai-tub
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

Thanks! I missed that this has been added :+1:
