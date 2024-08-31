From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcat: 1.1.1 -> 1.2.0
Date: Sat, 31 Aug 2024 23:40:48 +0000
Message-ID: <338411.rc1739934765@nixpkgs.nixlore.dev>
In-Reply-To: <338411.patch.48f8b025284a@nixpkgs.nixlore.dev>
References: <338411@nixpkgs.nixlore.dev> <338411.patch.48f8b025284a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338411#discussion_r1739934765
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/pgcat/default.nix b/pkgs/servers/sql/pgcat/default.nix
> @@ -3,46 +3,42 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests.version = testers.testVersion { package = pgcat; };
> +  };
>  
>    meta = with lib; {
>      homepage = "https://github.com/postgresml/pgcat";
>      description = "PostgreSQL pooler with sharding, load balancing and failover support";
> +    changelog = "https://github.com/postgresml/pgcat/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/postgresml/pgcat/releases";
```
https://github.com/NixOS/nixpkgs/pull/336200 not withstanding, I **really** dislike using `<github_url>/releases/tag/<tag>` over `<github_url>/releases`. I get this is up to personal preference, but you can read more about this here: https://github.com/NixOS/nixpkgs/issues/336454
