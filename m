From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:59:49 +0000
Message-ID: <411958.rc2182494022@nixpkgs.nixlore.dev>
In-Reply-To: <411958.patch.f9339c853ee7@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev> <411958.patch.f9339c853ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#discussion_r2182494022
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -289,15 +289,29 @@ PostgreSQL's versioning policy is described [here](https://www.postgresql.org/su
> [...]
> +  services.postgresql.package = pkgsUnstable.postgresql_18;
> +}
> +```
> +
> +When a beta package is used, a warning will be displayed during NixOS evaluation to ensure users are aware they are using a pre-release version.
> +
> +Packaging of pre-beta snapshots (e.g., from git) is not supported.
> +

```suggestion
It is possible to use beta versions with the NixOS `postgresql` module, but it requires explicit configuration:

```nix
{
  services.postgresql.package = pkgsUnstable.postgresql_18;
}
\```
```

(don't take the suggestion as-is I had to "escape" the end of the code-block, otherwise it wouldn't work with the suggestion...)
