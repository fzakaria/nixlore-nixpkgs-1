From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: change `pathInStore` to allow leading period
Date: Tue, 14 Jan 2025 01:32:31 +0000
Message-ID: <373285.c2588570992@nixpkgs.nixlore.dev>
In-Reply-To: <373285@nixpkgs.nixlore.dev>
References: <373285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373285#issuecomment-2588570992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have:

```
nix-repl> lib.types.pathInStore.check "/nix/store/foo-.bashrc"
true
```

So leading periods are already accepted, and it seems we can close this particular PR.

------

However,

> `types.pathInStore`
> A path that is contained in the Nix store. This can be a top-level store
> path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.

This should not include `/nix/store/.` or `/nix/store/..`. The exclusion of `.links` is ok, because that location is an implementation detail that should never be accessed by the evaluator, and not even by user generated config files.

Arguably `/nix/store/a/..` should also be rejected, but that's not currently the case.
