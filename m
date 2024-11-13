From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: do not default to sqlite
Date: Wed, 13 Nov 2024 14:51:25 +0000
Message-ID: <355606.c2473841202@nixpkgs.nixlore.dev>
In-Reply-To: <355606@nixpkgs.nixlore.dev>
References: <355606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355606#issuecomment-2473841202
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on the sqlite-default situation. We may want to revisit the phpfpm settings as well, they're IIRC pretty conservative here (I increased the worker settings a long while ago on my three-user-instance e.g.).

For me it wasn't such a big deal, but I wasn't aware of the situation about switching DBs makes it clear that we should provide a more reasonable default, thanks for bringing this to my attention @atemu 

>  to pgsql?

I'm wondering if this is a case for `system.stateVersion` here: this is a rather intrusive change and we don't have a reasonable way to warn.

> Probably enable postgresql itself?

Only when using a local socket path I'd say. I don't think it's nice having to turn off a postgresql on each node with a service talking to a postgresql instance.

> I'm not 100% certain it should be postgres because upstream's recommendations appear to favour mysql/mariadb.

The reason why the PHP ecosystem generally prefers MySQL/MariaDB/Percona is that establishing connections is far cheaper than on postgresql and in case of PHP this matters where each request bootstraps the framework, the DB connection etc. (there are ways around this with e.g. pgbadger).

OTOH I recall incompatibilities with certain MariaDB versions that didn't get fixed for months whereas I've seen Nextcloud installations with PostgreSQL being fine over years.

I'm not sure yet which I'd prefer, but I agree that we should change the default.
