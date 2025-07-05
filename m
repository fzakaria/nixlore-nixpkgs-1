From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 09:55:31 +0000
Message-ID: <411958.rc2187033296@nixpkgs.nixlore.dev>
In-Reply-To: <411958.rc2187012638@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.rc2187012638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2187033296
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -251,15 +251,25 @@ PostgreSQL's versioning policy is described [here](https://www.postgresql.org/su
> [...]
>  
>  This leaves a small gap of a couple of weeks after the latest minor release and the end of our support window for the .05 release, in which there could be an emergency release to other major versions of PostgreSQL - but not the oldest major we have in that branch. In that case: If we can't trivially patch the issue, we will mark the package/version as insecure **immediately**.
>  
> +It is possible to use beta versions with the NixOS `postgresql` module, but it requires an explicit configuration:
> +
> +```nix
> +{
> +  services.postgresql.package = pkgsUnstable.postgresql_18;

> I'd say we can probably remove the whole example, too. The note about the beta in the versioning policy should be enough.

Sure I don't mind
