From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Wed, 15 Jan 2025 19:44:10 +0000
Message-ID: <368137.c2593794520@nixpkgs.nixlore.dev>
In-Reply-To: <368137@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#issuecomment-2593794520
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the option is not sec, aka no private networking, then it is open to connect via TCP to other things.
> 
> Right but that's not the stated intention. Currently, networking doesn't appear to be restricted at all, so what this really does is add hardening?

No. If you check [the default service config](https://github.com/NixOS/nixpkgs/blob/6d019667fe7ef372c1032eb8cee0376c1f3547d4/nixos/modules/services/misc/paperless.nix#L60) that's underlying all unit definitions in the module, it sets `PrivateNetwork = true`.

> It's extremely confusing. The intention should be re-stated and explained in the commit message to remove this confusion.
> 
> > yeah and none local DBs are done via networking.
> 
> The correct hardening to apply would be to block networking entirely then.

That won't work since networking is required at least for the web frontend and the task queue to function. For the scheduler and consumer to work with a remote database, they also need to disable the default `PrivateNetwork = true` setting inherited from `defaultServiceConfig`.

I believe the commit message concisely explains that. Of course I'd welcome specific proposals for a better message. Do you have any?
