From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 15:33:24 +0000
Message-ID: <352966.c2453024751@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453024751
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. But doing nix-build -A postgresql.pkgs is really annoying, because of broken packages.

I fully agree here, I just don't have a really good idea right now.

> or are you thinking of nixosTests.postgresql.default and nixosTests.postgresql.wal-receiver etc. instead?

That'd be my suggestion, yes. May I ask what downsides you see with this?

> Do you want to run tests for all postgres versions when you build postgresql.tests?

No: my suggestion is to add `nixosTests.postgresql.pg_16` to `pkgs.postgresql_16.tests` basically.

> But I think the versioned attributes would still be one level below that.

Would be fine by me.

> Let's see what I come up with. The one thing that is still missing in my model is the extensions thing - but we can come to that later.

Yeah sure. I think the fact that the correct postgresql is tested in `postgresql.tests` and a subtree we can use for ci/OWNERS are two useful improvements already.
