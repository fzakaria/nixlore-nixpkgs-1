From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{12,13}Packages.pg_safeupdate: 1.5 -> 1.4
Date: Sat, 30 Mar 2024 13:49:08 +0000
Message-ID: <299136.c2028076095@nixpkgs.nixlore.dev>
In-Reply-To: <299136@nixpkgs.nixlore.dev>
References: <299136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299136#issuecomment-2028076095
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should apply that same approach here: The general guideline would be to keep those older versions around, to keep all major postgresql versions working. But if an older version should really miss some critical security fixes, then this can still be dropped.

Although in the case of timescaledb, this is not as easy as with pg_safeupdate. The number of releases, bugfixes and release notes is much bigger: https://github.com/timescale/timescaledb/releases

The latest CVE I can find was solved in 2.9.x, so even 2.11.2 (the last version to support PostgreSQL 12) should be safe. But it's certainly not easy to make that distinction of which older version is fine to keep and which is not.
