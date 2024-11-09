From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg-dump-anon: use latest postgresql available
Date: Sat, 09 Nov 2024 16:56:49 +0000
Message-ID: <354526.c2466291578@nixpkgs.nixlore.dev>
In-Reply-To: <354526@nixpkgs.nixlore.dev>
References: <354526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354526#issuecomment-2466291578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which is kind of an argument against the "let's split the init of new major and bump of postgresql" that we discussed earlier.

Now that I'm thinking about it, the approach actually seems like a rather bad idea: you can deploy postgresql 17 instances on 24.11 now, but a lot of software will fail to talk to it (given that the `libpq` most stuff is using is still postgresql 16), right?

So, first of all, I'd say that yes, we should couple adding new majors with making it the default attribute[1].

The question is now, what do we do with 24.11?
I think adding something to the release notes is the least (and perhaps even an eval-warning).

[1] FTR and as discussed, this doesn't imply that this will be the default postgresql version installed by NixOS.
