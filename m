From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Fri, 09 May 2025 10:33:55 +0000
Message-ID: <404315.c2866044729@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2866044729
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason we want this over the current state now that we're in agreement on #403645?

Yes, because otherwise I would need to use `ensureUsers` for the pgBackRest module. So this is kind of orthogonal to the above.

> Also, what's the benefit of embedding this into the module over letting modules write their own map as Hydra does it?

The problem is, that there can only be one map active, realistically. That's because PostgreSQL will stop at the first matching line in `pg_hba.conf`. So we're talking about the case of unix socket connections, so all relevant lines will start with `local`.

The current situation, before this PR, is as follows:

- Without any custom maps / pg_hba lines, you can do peer authentication, for example login with the `postgres` db user as the `postgres` system user. The names match. This works for all databases.
- Once you add a `local all all peer map=my-map` in either a different NixOS module or in your downstream config, you risk locking out the `postgres` system user from the `postgres` database role, if you're not explicitly writing a rule for it as well. That's what I tried first - I added a `my-map pgbackrest postgres` line to pg_ident, to allow the `pgbackrest` user to login with the `postgres` role. This breaks many other users.
- In fact... the same thing is happening with the hydra NixOS module right now. This module needs to explicitly add a `hydra-users postgres postgres` line, otherwise it would lock out the postgres user. Now, no matter whether I create a new user with ensureUsers for `pgbackrest` or whether I create my own map in the pgBackRest module - the pgBackRest module and the hydra module won't work together. It will not be possible to backup the hydra database with pgBackRest, because the pgbackrest system user would not be allowed to login to that database.

I only realized the last case while writing it up. This means that what I do in this PR is not enough - imho, we need to either:
- forbid modules from writing their own maps and only provide one central map via the postgresql module, where everybody else can just add to, or
- have each module define their own map, but instead of targeting a specific database like the hydra module does it, those should target a specific database role. So the hydra map would have `local all hydra peer map=hydra` in it, and this map would only map to the hydra database user. This means the PostgreSQL module itself would provide a map for `postgres` role, to which downstream packages could append to.

I think the latter makes the most sense.

> Regarding
> 
> > This is annoying, because it might lead to conflicts with user defined rules.
> 
> I think what we do in there should we well-documented so people can spot conflicts like that. Additionally, it may be an option to do some RFC42-like stuff here?

Yes, we need to document whatever we come up with here.

With RFC42-like stuff, you mean that we give the current `authentication` and `identMap` options more structure instead of just free-form text-file? I think that makes sense as well.
