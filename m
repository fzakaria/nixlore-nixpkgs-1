From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 16:05:44 +0000
Message-ID: <294504.c2120754058@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120754058
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther I'm not sure if I understand what you mean with
> 
> > I think this is actually worse than having a libpq package, which only pretends to be lib-only, but is in fact a full postgrest_latest package. The use-case should still be clear from the libpq name alone.

The biggest/only risk you get when you use an "alias only" libpq package in a "wrong" context is that you set up a cluster with a specific pg major version, then the `libpq` package will be updated automatically and your cluster will be broken until you upgrade it. This is a very explicit failure, though, because the server will refuse to start up then.

It's exactly the same when you just run your cluster with the `postgresql` package instead of a `postgresql_15` package or similar. The only difference is that `postgresql` does not point to latest automatically. I'm unsure what the policy here actually is: When is this updated to point to v16?

> But regarding the reference check issue: what about exposing the postgresql the libpq is "derived" from via passthru? Then you could do something like `disallowedReferences = [ buildPackages.libpq buildPackages.libpq.postgresql]`.

This doesn't really make it better imho, because now the package is kind of special and needs to be dealt with in a special way. So now the biggest risk is that it's mis-used and some reference checks go wrong silently. Imho, this is worse than the other risk stated above.
