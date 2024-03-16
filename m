From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 16 Mar 2024 18:07:40 +0000
Message-ID: <294504.c2002070017@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2002070017
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this `libpq -> postgresql_latest.lib` top-level attribute will actually work. IIUC, when passing `postgresql` as a `buildInput`, it is actually using `lib.getDev` behind the scenes, to use the dev output of the postgresql package. But this won't work with this kind of libpq package - because `lib.getDev postgresql.lib` does **not** return the -dev output, but still only the -lib output. Without any of the headers, pkg-config files and static libraries... linking against libpq will certainly fail.

Yep, I came to the same conclusion a while back.

> Of course the fix is simple - just make `libpq` point to `postgresql_latest` directly and not the lib output, which will have everything we actually wanted to, now that the outputs are split cleanly.

I don't think this is a great solution either. I would find it pretty surprising if installing `libpq` included the entire postgresql server. In that case I'd rather just not have a `libpq` package ta all.

Alternatively I could see `libpq` be a variant of the posgresql package with a few overrides that make it skip building the server bits. But iirc the package maintainers were against this idea.

> One thing that is still missing right now, is that the -dev/lib folder must be added to the pkg-config file, so that libpgcommon, libpgport etc. can be found.

> I wonder how this would work before this PR anyway. Currently, those libraries are in the default output, but neither pg_config nor the pkg-config files have any mention of the default output's /lib directory.

This is one of the reason I still think a separate `libpq` package is the right move. This is just not solvable in any reasonable way with a single package with multiple outputs. `pg_config` can only refer to one `lib`, and there are two of them. It's as simple as that.
