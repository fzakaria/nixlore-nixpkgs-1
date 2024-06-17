From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Mon, 17 Jun 2024 13:10:43 +0000
Message-ID: <320323.c2173360871@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2173360871
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked: `template1` contains a lot of relations and indexes for the catalogs. I think just doing `REFRESH COLLATION` might not be enough, but I'm not 100% sure, because I didn't check which collations those would use.

> However, I don't think doing a REINDEX on each restart doesn't seem nice as well.

Certainly not, no.
