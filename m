From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hedgedoc hardening regresses Sqlite backend
Date: Sat, 13 Jan 2024 01:04:33 +0000
Message-ID: <280588.c1890224787@nixpkgs.nixlore.dev>
In-Reply-To: <280588@nixpkgs.nixlore.dev>
References: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588#issuecomment-1890224787
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The database path is supposed to be added to `ReadWritePaths`, whitelisting it from `ProtectSystem`. There was no default value provided for `settings.db.storage` before #244941, so I don't think the updated example (and now default) of `/var/lib/${name}/db.${name}.sqlite` -> `/var/lib/${name}/db.sqlite` should be causing any issues.

I noticed that it only gets added when using `settings.db.storage`, and not with `settings.dbUrl`. I believe there's a case where if you had configured your database by `dbURL = "sqlite:/var/lib/codimd/db.codimd.sqlite"`, it would be broken in this way. But looking at config from the gist, that doesn't seem to be what's happening here.

@bgamari Do you have the value of `ReadWritePaths` on the broken setup readily available? If not, I'll set up a reproduction.
