From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Sun, 22 Jun 2025 19:18:23 +0000
Message-ID: <418504.c2994388463@nixpkgs.nixlore.dev>
In-Reply-To: <418504@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#issuecomment-2994388463
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a GitHub App work, or does that still count towards the "installation's" rate-limit?

That's still unclear to me. The docs suggest that a different app should have a separate limit. But I'm not 100% sure my observations matched that. I will make an experiment.

> I guess if this is a one-time thing, then using a real user's (or a "machine" user's) Personal Access Token isn't _too_ horrible.

I looked into this a bit. A few things around this:
- To create a fine-grained PAT for the NixOS/nixpkgs scope, this token needs to be approved by org owners. That makes little sense, imho, then we're better off to create a separate app for it once.
- We could use an OAuth token. But that would have **full** access. Depending on where this runs, this might not be the best idea.
- I looked into passing a token as the workflow input when dispatched. But I can't find anything on secrets being supported there - so I'd rather not do that. No idea where it might be logged eventually.
- I also looked into... extracting the labels script as a separate javascript file, which can be required in the actions and run manually locally. It could potentially be possible, but it needs more "infrastructure" than I'm currently happy with...

> Theoretically, we could even run a tweaked workflow in a fork, but hardcode it to target this repo. That way we don't need to merge anything into nixpkgs to achieve this one-time pass.

We'd still have to pass that token. So in this case, we'd have to store the OAuth token as an actions secret in the fork. That could work, but I'm still not too happy about it.

I'll look into getting some `/rate_limit` responses with different tokens next, to see what that "installation" thing really is.
