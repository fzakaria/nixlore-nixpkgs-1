From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: do not default to sqlite
Date: Wed, 13 Nov 2024 15:17:37 +0000
Message-ID: <355606.c2473917674@nixpkgs.nixlore.dev>
In-Reply-To: <355606@nixpkgs.nixlore.dev>
References: <355606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355606#issuecomment-2473917674
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if this is a case for `system.stateVersion` here: this is a rather intrusive change

Yeah existing installations should remain on sqlite and stateVersion of current release + 1 should default to the alternative.

> we don't have a reasonable way to warn.

We could show a warning in the default of `dbtype` if we're in an affected stateVersion. That way users who are on the default would see it and those who explicitly set `dbtype = "sqlite"` will not see it.

What I have more issue with is what we'd even tell the user in the warning. "Hey ur db sux but you can't fix it, kthxbye" wouldn't be very helpful ^^'

> The reason why the PHP ecosystem generally prefers MySQL/MariaDB/Percona is that establishing connections is far cheaper than on postgresql and in case of PHP this matters where each request bootstraps the framework, the DB connection etc. (there are ways around this with e.g. pgbadger).
> 
> OTOH I recall incompatibilities with certain MariaDB versions that didn't get fixed for months whereas I've seen Nextcloud installations with PostgreSQL being fine over years.

Always good to remind myself that there's a reason I don't touch PHP.

This sounds to me like postgres would be the sane low-maintenance default and admins of larger instances could opt to use mariadb should they need it for performance reasons. This maps to how redis/memcached are optional. Also keeping in mind that premature optimisation is the root of all evil, I don't see any great need to have mariadb be the default.
