From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Mon, 17 Jun 2024 20:31:57 +0000
Message-ID: <318727.c2174370830@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#issuecomment-2174370830
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been put off by the deprecation of sqlite (see [upstream changelog](https://manual.seafile.com/upgrade/upgrade_notes_for_11.0.x/#dropped-sqlite-database-support)). It seems to work, but I wouldn't assume this will be the case for long. Are you aware of a decision change?

No, I just missed that in the changelog somehow :facepalm:
I'll re-draft this and see if I can get mysql working in a decent amount of time.

>  I see you setup seahub DB from the sql scripts, I've relied on django migrations because it felt weird to have both mechanisms in place. But I guess this is closer to what upstream does.

I actually undid this, I originally thought the SQL script was required because during my first attempted upgrade the migration silently failed. The django migrations do work normally and are simpler to use so I've reverted to only using them.

>  Regarding CSRF protection, disabling it is not an option (at least to me), but the CSRF_TRUSTED_ORIGINS approach in conf is quite common (and recommended by upstream). Maybe we should expose this through the module (alternatively, this can already be set through extraConfig)?

By "disabling" CSRF I meant simply adding the domain to CSRF_TRUSTED_ORIGINS, because I saw this as "bypassing" the protection for that specific origin - it was just bad phrasing from me. Exposing the setting in the module seems like a good choice considering how often this will be required for users to set.
