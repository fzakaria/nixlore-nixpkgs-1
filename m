From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.18 -> 12.19, 13.14 -> 13.15, 14.11 -> 14.12, 15.6 -> 15.7, 16.2 -> 16.3, fix CVE-2024-4317 for 14+
Date: Sat, 11 May 2024 07:30:17 +0000
Message-ID: <310580.rc1597383606@nixpkgs.nixlore.dev>
In-Reply-To: <310580.rc1597284693@nixpkgs.nixlore.dev>
References: <310580@nixpkgs.nixlore.dev> <310580.rc1597284693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310580#discussion_r1597383606
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -516,6 +516,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
>      Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
>  
> +- `postgresql_12` will be EOL on Nov. 14 2024 which is within the lifetime of 24.05. Thus it has been dropped.
> +

The point is, that **no** postgresql major version receives security fixes in this time - the fixes will be made in the source repo, but the release is only happening in February for all major versions. The [minor release roadmap](https://www.postgresql.org/developer/roadmap/) does say:

> The PostgreSQL project aims to make at least one minor release every quarter, on a predefined schedule. If it becomes necessary due to an important bugfix or security issue, more releases will be made between these dates, so this list should be considered a minimum. At each of these dates, a new minor release will be made for each [supported version](https://www.postgresql.org/support/versioning/).

So they do consider releasing inbetween - it just practically never happens. The only case in the last couple of years was [PostgreSQL 14.4, which fixed a data corruption bug](https://www.postgresql.org/about/news/postgresql-144-released-2470/). But this was 2022, so v14 was about year old - which is nothing compared to the version immediately before EOL, which has been out there for 5 years.

Not having PostgreSQL 12 in the repo from now on has serious drawbacks for me, though:
- We use nixpkgs to test PostgREST in CI against all supported PG versions - i.e. we must test against v12 until at least November.
- If v12 is dropped we are effectively blocked from updating nixpkgs. It's not easily possible to add an override for v12, because I don't know how to deal with that removed patch, which was specific for v12, in an override.

I'd argue for everyone who still wants to use v12 its much more of a problem security-wise if they stop updating nixpkgs for half a year instead of having the **very theoretical** chance that in the 5 weeks after EOL there will be a critical security issue detected in v12, which has been battle-tested for years already. And if that's really the case, then they are hopefully finally considering to upgrade from v12 to a more recent major by that time anyway.
