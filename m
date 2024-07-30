From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Tue, 30 Jul 2024 17:00:41 +0000
Message-ID: <317881.c2258807399@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2258807399
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange any final thoughts on this?

Yes. I don't think this should get merged as is.

It uglifies this derivation and exposes footguns to an extent, that I am not willing to maintain.
I will try to mention a few points, but ultimately, I won't be able to delegate much time into this any time soon.

- There are no checks in place. A check phase should be added to validate whether the specified modules are actually part of the resulting binary. This isn't as straight forward if one wants to take cross compilation into account. But still, some sort of check is absolutely necessary. There are many ways to approach such check.
- The `src` FOD hash is now more than 50 lines apart from the last hash in the file, the `vendorHash`. We usually try to avoid this in nixpkgs where possible. There are multiple reasons, one of them being that it's easy to overlook one of the hashes. Totally avoidable here. `vendorHash` should get moved somewhere closer to the other hashes.
- The derivation in general is a mess now. Things have been moved to a `let in` to then be inhered. Things could easily be inherited and deduplicated without the use of `let in`. It would even result less duplication.
- The approach how things are deduplicated is simply inconsistent. E.g. `pname` exists in the `let in` scope, is then inherited in the "vanilla" `buildGoModule`, but then in `passthru`, `caddy.pname` is used instead of `pname` from the `let in` scope.
- There are smaller imperfections, like `{ repo, version, ... }` should be `{ repo, version }`, because there are no unknown overflows.
- This should leverage FOD store path invalidation, or whatever this concept may be called. Some representation of `caddyModules` should end up in `goModules.pname`. As it stands, it's currently `/nix/store/<hash>-caddy-with-plugins-2.8.4-go-modules`. If it encoded `caddyModules` in there instead, a change in `caddyModules` would result in a missing store path, a FOD hash lookup at cache.nixos.org, which is essentially guaranteed to fail, a forceful local build of `goModules`, which then gets validated against the provided FOD hash, which may or may not be accurate after the `caddyModules` modification.

And of course, it does not use `xcaddy`. I advocate for `xcaddy` and don't quite agree with the reasoning against it:

> Every method that I've seen which uses `xcaddy` seems to require bypassing the Nix sandbox to allow network connectivity during the build process, via the `outputHash` fixed-output derivation.

The `xcaddy` approach I suggested uses a single FOD for `src` and then `null`s `vendorHash`.
Meaning it requires a single FOD just like this variant requires a single FOD, additional to the vanilla derivation, that is.

> Wouldn't it be more idiomatic to not use `xcaddy`? [This section](https://github.com/caddyserver/xcaddy?tab=readme-ov-file#warning-pro-tip) of `xcaddy`'s GitHub page suggests not using it if it conflicts too much with one's build system.

I don't see how `xcaddy` conflicts with our build system. Can you elaborate?

And finally, as said before, `xcaddy` provides an FS `--embed` feature out of the box. While niche, it would be fairly trivial to add and expose it in our abstraction, if it's based on `xcaddy`.

So no, I strongly believe this should not get merged as is.

@flokli, if you want to take responsibility for it, dismiss my blocking review and merge it. I won't stop you.

However, I would like to be removed from `caddy.meta.maintainers` in that case. No hard feelings. I am just not willing to maintain this. You can either add another commit dropping me to this PR, or I'll open a follow-up PR when I find time.
