From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 10 Mar 2024 17:52:22 +0000
Message-ID: <294504.c1987309421@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-1987309421
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this output available, it's easy to create a top-level attribute libpq pointing to the latest version's lib output automatically

I don't think this `libpq -> postgresql_latest.lib` top-level attribute will actually work. IIUC, when passing `postgresql` as a `buildInput`, it is actually using `lib.getDev` behind the scenes, to use the dev output of the postgresql package. But this won't work with this kind of libpq package - because `lib.getDev postgresql.lib` does **not** return the -dev output, but still only the -lib output. Without any of the headers, pkg-config files and static libraries... linking against libpq will certainly fail.

Of course the fix is simple - just make `libpq` point to `postgresql_latest` directly and not the lib output, which will have everything we actually wanted to, now that the outputs are split cleanly.
