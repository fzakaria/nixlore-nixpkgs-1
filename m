From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Mon, 28 Oct 2024 18:07:10 +0000
Message-ID: <345260.c2442283925@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#issuecomment-2442283925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, this now only contains the changes to move `postgresql` from 16 to 17.

> > I can't nearly complete a run of it, though, without crashing my machine.
> 
> That is not expected.

Still no change. About 5000 packages need to be rebuilt and eventually memory usage is so high, that sway becomes entirely unresponsive. I tried disabling swap, no difference. I also tried disabling memory overcommit - but that will just prevent nix from building much earlier, because it can't allocate memory. Not sure what's going on.

I am now trying again by moving `/tmp` off of `tmpfs`, maybe that helps...

> > I would love to have a way to only test direct reverse dependencies of `postgresql` - but I don't know how.
> 
> We could do a hydra jobset but how do you assess the situation outside of postgres extensions: Are there expected to be many breakages?

There shouldn't be many, I guess. The majority of libpq users should just keep working. The blast radius might be higher, because of reverse dependencies, though. Most packages using libpq directly would be some kind of drivers, so they would affect a lot of packages. Once those build successfully... everything behind that should not be a problem anymore.

It would be great if `nixpkgs-review` had a flag to only test **direct** reverse dependencies and not "everything that changed"...

---

I am currently testing whether `python3Packges.psycopg` works now - it should, it has been updated in the meantime. `python3Packages.asyncpg` now has an update upstream, which supports pg17, I will try to update to that as well.
