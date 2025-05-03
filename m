From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Sat, 03 May 2025 15:55:46 +0000
Message-ID: <403645.c2848685577@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#issuecomment-2848685577
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My primary motivation is indeed [#346886 (comment)](https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2839062089). And I think the split into `postgresql.service` + `postgresql.target` + a service waiting for the server to be through recovery is the best thing we can do there. So even if we remove all of the ensure options, I would still want to keep the `-setup`, even if it's renamed `-wait-for-read-write` or so. I don't think we can work around the fact that PostgreSQL reports "ready" when the server is read-only in any other way.

I wanted to add, that the issue originates in an ensure-style option, but that I had hit the issue elsewhere as well - while writing a VM test for pgBackRest without any connection to ensure options... until I just realized that that's not true, and I am in fact using `ensureUsers` for a `pgbackrest` user in the module...

So now I do question how much #346886 is actually about "recovering from backup" or about "ensure style options". Hmm....
