From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Wed, 13 Nov 2024 16:28:02 +0000
Message-ID: <355010.c2474113585@nixpkgs.nixlore.dev>
In-Reply-To: <355010@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#issuecomment-2474113585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be fine with doing the plv8 check only in the non-JIT test-cases of the `postgres` test for now to get this out. But I'd like to split this off to make sure we also have reasonable coverage of MemoryDenyWriteExecute being turned on.

Makes sense to me.

> An idea I just had was that we could actually build a single VM test for all extensions that require testing using the VM-test framework, but that'd obviously have the downside that `postgresqlPackages.X.tests` would fail if an unrelated extension is broken.

I thought about that as well, but as you say this won't work nicely for passthru tests.. so don't think this is that helpful overall.

> Idk. personally I'd be fine with the amount of VM tests, it's not like I'd expect contributors to run all of them.

I think we can reduce the number of VM tests a bit as well, by moving some of the tests into the extension's derivation as non-VM. I already did that with two of the extensions in the passthru.tests PR. There are two more that could be done like that (tsja and wal2json, IIRC). They just need a bit more fiddling with the code than I was willing to invest in that PR.
