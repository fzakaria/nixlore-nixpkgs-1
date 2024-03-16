From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 16 Mar 2024 18:22:05 +0000
Message-ID: <294504.c2002077239@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2002077239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Of course the fix is simple - just make `libpq` point to `postgresql_latest` directly and not the lib output, which will have everything we actually wanted to, now that the outputs are split cleanly.
> 
> I don't think this is a great solution either. I would find it pretty surprising if installing `libpq` included the entire postgresql server. In that case I'd rather just not have a `libpq` package ta all.

I agree. This kind of `libpq` package would still have one advantage, though: The name makes it pretty obvious that this should only be used when using the client libs and not the server. Assume this package is used everywhere instead of the current `postgresql` - this would make it much easier to update all other packages to use the latest libpq all the time. `libpq` would only be a different name for `postgresql_latest`, which should decourage even more to use it as a server package anywhere.

> Alternatively I could see `libpq` be a variant of the posgresql package with a few overrides that make it skip building the server bits. But iirc the package maintainers were against this idea.

There's one more problem here: I am experimenting with building with meson to allow building in `pkgsStatic`. This works. But meson doesn't support "building only the lib" - at least not in the way it's used in postgresql.

> > I wonder how this would work before this PR anyway. Currently, those libraries are in the default output, but neither pg_config nor the pkg-config files have any mention of the default output's /lib directory.
> 
> This is one of the reason I still think a separate `libpq` package is the right move. This is just not solvable in any reasonable way with a single package with multiple outputs. `pg_config` can only refer to one `lib`, and there are two of them. It's as simple as that.

Well it seems to be already solved, actually. The pg_config/pkg-config might not point at this `-dev/lib` directory, but I suspect it's added to `NIX_LDFLAGS` behind the scenes, so it's still available anyway.

There is one other idea I have, that could be tried:
- Move the pkg-config files, static libs and client-side headers to the `-lib` output. Basically make the `-lib` output "self-contained".
- Then link `top-level.libpq` to the lib output only. There would be no need to have `getDev` return the dev output anymore - the lib output would be enough.
- Then provide `pg_config` in **both** the -lib output and the `-dev` output. The version in `-lib` should only point at the lib output itself, to keep closure size small. The version in `-dev` could work as it does right now.

This could work - but I'm not sure it's worth the added complexity. I think the currently proposed solution here is actually ok already. Maybe if we rename top-level `libpq` to `postgresql_latest` and discourage used of it as a server-package to rely on, it would already be enough?
