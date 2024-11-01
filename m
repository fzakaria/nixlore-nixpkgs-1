From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: use team
Date: Fri, 01 Nov 2024 16:59:52 +0000
Message-ID: <352905.rc1826066338@nixpkgs.nixlore.dev>
In-Reply-To: <352905.patch.184cda2b9420@nixpkgs.nixlore.dev>
References: <352905@nixpkgs.nixlore.dev> <352905.patch.184cda2b9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352905#discussion_r1826066338
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -320,7 +320,7 @@ let
>        description = "Powerful, open source object-relational database system";
>        license     = licenses.postgresql;
>        changelog   = "https://www.postgresql.org/docs/release/${finalAttrs.version}/";
> -      maintainers = with maintainers; [ thoughtpolice danbst globin ivan ma27 wolfgangwalther ];
> +      maintainers = with maintainers; [ danbst globin ivan ] ++ teams.postgres.members;

Let's also take the chance to discuss / ask about the other maintainers listed here. My experience over this year was, that nobody else except @ma27 ever commented on any of the related Pull Requests I made - which is absolutely fine. In the beginning it was just confusing to me, because the package looked well maintained from looking at the list of maintainers - but it turned out not to be true.

Looking at activity in nixpkgs in general and at postgresql specifically, I think we should:
- Remove @danbst from the list of maintainers, last active in nixpkgs in ~2020 ([pull requests](https://github.com/NixOS/nixpkgs/pulls/danbst), [commits](https://github.com/NixOS/nixpkgs/commits?author=danbst)).
- Check-in with @globin, who [committed](https://github.com/NixOS/nixpkgs/commits?author=globin) to nixpkgs as of July this year, but apparently never had [any PRs related to PostgreSQL](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Aglobin+postgresql+is%3Aopen). @globin do you still want to be a maintainer for PostgreSQL? Seems like this could be a case of "I'd like to be notified about changes", in which case I'd suggest we add a comment accordingly, so that people looking at the list can tell they wouldn't need to expect an answer / review here?
- Check-in with @ivan who recently removed himself from `postgresqlPackages.pg_embedding` in #324978. @ivan did you just forget to remove yourself here or would you like to remain maintainer for `postgresql`?
- Check-in with @thoughtpolice - you still seem to be very active on nixpkgs, but haven't heard anything from you in the context of `postgresql`. Would you (still) like to be part of the postgresql team?
