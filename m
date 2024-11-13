From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Wed, 13 Nov 2024 16:11:54 +0000
Message-ID: <355010.c2474068863@nixpkgs.nixlore.dev>
In-Reply-To: <355010@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#issuecomment-2474068863
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt OK rebased now to have a look. :) 

> I don't understand what that means. I might have missed something, but I think the current approach in here, i.e. adding plv8 to the postgresql test, will break this for the JIT variants. (After rebasing on my fix, ofc)

To me the conversation above read like the hardening checks in the module itself were the issue, however these can be evaluated even if the extensions are marked as broken.

But you're right, using plv8 in the test-case is the problem.

> We already have 120 instances of PostgreSQL VM tests, I'd be reluctant to create five more.

I'd be fine with doing the plv8 check only in the non-JIT test-cases of the `postgres` test for now to get this out.
But I'd like to split this off to make sure we also have reasonable coverage of MemoryDenyWriteExecute being turned on.

An idea I just had was that we could actually build a single VM test for all extensions that require testing using the VM-test framework, but that'd obviously have the downside that `postgresqlPackages.X.tests` would fail if an unrelated extension is broken.

Idk. personally I'd be fine with the amount of VM tests, it's not like I'd expect contributors to run all of them.
