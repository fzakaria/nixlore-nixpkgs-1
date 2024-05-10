From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.18 -> 12.19, 13.14 -> 13.15, 14.11 -> 14.12, 15.6 -> 15.7, 16.2 -> 16.3, fix CVE-2024-4317 for 14+
Date: Fri, 10 May 2024 22:48:12 +0000
Message-ID: <310580.rc1597284693@nixpkgs.nixlore.dev>
In-Reply-To: <310580@nixpkgs.nixlore.dev>
References: <310580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310580#discussion_r1597284693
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

This policy feels off for the case of PostgreSQL:
- This means that the two latest minor versions of an to-be-EOLed version never makes it into nixpkgs and people who are still stuck on v12 will likely not update to those minors, which would still contain CVE fixes.
- The EOL date is really only a few weeks too early, right?

In fact, I would argue this is not even true. The **final release** is on Nov. 14, but it is only effectively EOL, when the **next** set of minor releases comes around, so all other major versions receive a minor update, but v12 doesn't. And that would be three months after that, so in February 2025.

Otherwise you would have to drop all major versions for PostgREST in the time between two minor releases... because they don't receive updates in that span.

I think v12 should be removed for 24.11, but not for 24.05.
