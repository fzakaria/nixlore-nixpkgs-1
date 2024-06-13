From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Thu, 13 Jun 2024 00:15:29 +0000
Message-ID: <317881.c2164122181@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2164122181
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I'm misunderstanding, but it seems that (to your point about `lib.fakeHash`), it _is_ being used for `vendorHash`. When I try to compile `caddy` with plugin(s) with `vendorHash = ""`, it specifies `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=`, not the default `vendorHash` of `caddy`.

An empty FOD hash (e.g. `vendorHash = ""`) and `lib.fakeHash` result in the same here.
The former is implemented right in nixcpp, while the latter is part of nixpkgs.

So when I wrote

> This also comes with the added benefit, that the `vendorHash` can be left empty by default to use `lib.fakeHash` instead of the vanilla caddy-without-plugins one.

I was referring to the universal "dummy hash" that is `sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=` that both nixcpp and nixpkgs use, saving me from having to copy it from somewhere.
You can use `""` if you want.

Furthermore, the important bit is

> [...] `vendorHash` can be left empty by default [...] instead of the vanilla caddy-without-plugins one.

I foresee a lot of users using the suggested `caddy.override { }` pattern from #259275 (and this PR here), but forgetting to specify `vendorHash`, which would result in the default vanilla variant.

We don't have any checks whether the specified plugins are actually part of the build and resulting binary yet.
We should add something like that.

If we had a dedicated entrypoint in `passthru` that would default to `vendorHash = ""`, accidentally building vanilla Caddy despite specifying plugins couldn't happen.
One foot gun less.

> Also, I thought `passthru` was for attributes that don't affect the build itself.

Yep, that's intentional. Changing something in `passthru` won't trigger rebuilds of the package itself. We want that.

> Are you suggesting something like using `passthru` along with a wrapper for a package of `caddy` with external plugins? Something like [this](https://github.com/NixOS/nixpkgs/blob/573a75cb4ac63cce91d4e7d003f5779ff9c7cae9/pkgs/development/tools/gauge/wrapper.nix#L48)?

Yes.

However, note that I suggested and requested Caddy with plugins to not replace the current vanilla Caddy in the [linked comment](https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1962974820):

> I do, however, not like, that this replaces current caddy package.
> [...]
> How about the following:
> We keep the current caddy drv as is, and add a with-external-plugins in passthru.
> [...]

Which this PR doesn't. This PR, just like #259275, replaces the current Caddy derivation.

And lastly, some time passed since my initial linked comment in #259275 and I changed my mind about one detail in the meantime.

I now heavily prefer the `xcaddy`+`XCADDY_SKIP_BUILD=1` approach over the custom `modBuildPhase` and `preBuild` phases.

This also has the added benefit of giving us `xcaddy`'s `--embed` feature for free (that has been released as part of https://github.com/caddyserver/xcaddy/releases/tag/v0.4.0).

I hope this clears up some questions.
