From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Mon, 17 Jun 2024 13:34:06 +0000
Message-ID: <318727.c2173412881@nixpkgs.nixlore.dev>
In-Reply-To: <318727@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#issuecomment-2173412881
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @melvyn2 for looking into this. I've been put off by the deprecation of sqlite (see [upstream changelog](https://manual.seafile.com/upgrade/upgrade_notes_for_11.0.x/#dropped-sqlite-database-support)). It seems to work, but I wouldn't assume this will be the case for long. Are you aware of a decision change?
I see you setup seahub DB from the sql scripts, I've relied on django migrations because it felt weird to have both mechanisms in place. But I guess this is closer to what upstream does.
Regarding CSRF protection, disabling it is not an option (at least to me), but the `CSRF_TRUSTED_ORIGINS` approach in conf is quite common (and recommended by upstream). Maybe we should expose this through the module (alternatively, this can already be set through `extraConfig`)?
