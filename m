From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tandoor-recipes: Simplify test setup
Date: Mon, 23 Oct 2023 09:33:45 +0000
Message-ID: <262864.c1774795363@nixpkgs.nixlore.dev>
In-Reply-To: <262864@nixpkgs.nixlore.dev>
References: <262864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262864#issuecomment-1774795363
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using Postgres in the test is to have a showcase of how to setup the module with that DB as a backend: this is the recommended setup by upstream and what should be tested as it is what is most likely to be used when setting up the service.

In that case the Postgres setup should probably be the default created by the Nix module. Basically, it's unlikely that anyone would intuitively set up the service in this way if that's not how the defaults work, so the original test is unlikely to match actual user setups. And there *should* be a test of the default setup, since that's what people are most likely to try first. Another test of a different DB engine could be useful, but would IMO be far less likely to be implemented by anyone who just wants a working service.
