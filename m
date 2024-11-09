From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 17:02:20 +0000
Message-ID: <354526.c2466299190@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2466299190
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I'm thinking about it, the approach actually seems like a rather bad idea: you can deploy postgresql 17 instances on 24.11 now, but a lot of software will fail to talk to it (given that the `libpq` most stuff is using is still postgresql 16), right?

I don't think everything will be broken. Most applications using libpq 16 will just keep working with a v17 server.

> The question is now, what do we do with 24.11?
> I think adding something to the release notes is the least (and perhaps even an eval-warning).

I don't think we need an eval warning, probably not even something in the release notes.

Imho, we had the same situation with `postgresql = 15`, but 16 in the tree already, for a long time, right?

I expect very packages to break like pg-dump-anon here.
