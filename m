From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos/postgresql: move database and user creation into own unit
Date: Tue, 29 Apr 2025 13:54:11 +0000
Message-ID: <400018.c2839020540@nixpkgs.nixlore.dev>
In-Reply-To: <400018@nixpkgs.nixlore.dev>
References: <400018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400018#issuecomment-2839020540
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could introduce a target for postgres

I think this is the best approach.

A `postgresql.target` which includes `postgresql.service` and `postgresql-setup.service`.

The migration would be just replacing `postgresql.service` with `postgresql.target` inside nixpkgs - that should work everywhere, I think.

I can still run `systemctl stop postgresql`, because that will hit the service.

People not migrating from .service to .target in downstream configs might also not be affected, as long as they don't have other dependencies failing because of ensure kicking in too late. And in that case, they can fix it with the same change.

Seems like the least intrusive approach.

As written above, we should do this for initialScript as well.
