From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: implement auto-restart & rework dependencies of postgresql.target
Date: Sat, 12 Jul 2025 16:24:46 +0000
Message-ID: <424625.c3065817763@nixpkgs.nixlore.dev>
In-Reply-To: <424625@nixpkgs.nixlore.dev>
References: <424625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424625#issuecomment-3065817763
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the fix regarding bindsTo
> 
> I'd like to give people a chance to sanity-check my approach and see if there's something I missed.

There's two things I can think of:
- Is there any difference in how these actions propagate from `postgresql.target` *onwards* to other deps or is there a reason to believe there could be such a difference?
- Did you also confirm how the reverse behavior is for a potential `postgrest.target` failure? Aka, when the `postgresql.service` succeeds, but the `postgresql-setup.service` fails, `postgresql.target` will fail as well, right? Will this have any effect on `postgresql.service`? Just making sure, because it's not part of the table.

Now that I'm writing it up... the relationship between `postgresql.target` and `postgresql-setup.service` seems to have changed from `bindsTo` -> `requires` only - but no corresponding change for `postgresql-setup.service` like for `postgresql.service`. Is that intended?
