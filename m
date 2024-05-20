From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 11:12:09 +0000
Message-ID: <294504.c2120228262@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120228262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, another follow-up would be to move psql into its own output (and provide an attribute for that), right? That's something I've been wanting for a while and I'd take care of that eventually :)

Well, I'm not really happy with how the `libpq` package is split via symlinks right now, see https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573339414.

We have multiple options to choose from here:
- Make `libpq` just an alias for `postgresql_latest`. In this case it would provide latest `psql`, too.
- Make `libpq` a separate package, which is built independently. Requires rebuilding latest postgres twice - once the full package and once only libpq. This (building twice) was heavily argued against in the related issues. This could possibly be extended to have a single "postgresql client" package, which includes `psql` and other client binaries and libpq.
- Copy the relevant files and patch their references instead of symlinking as proposed in https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1573349227. Kind of a middle ground between the two, which doesn't require a full rebuild, but could become rather hacky.

I'm heavily leaning to keeping it simple and just adding the alias to always point to the latest postgresql version.
