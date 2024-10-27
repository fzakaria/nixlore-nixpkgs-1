From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Sun, 27 Oct 2024 10:46:44 +0000
Message-ID: <346886.c2439963675@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439963675
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also think about removing those three lines via patch:

https://github.com/postgres/postgres/blob/e18512c000eeb0da3509c37ef4a3ce0530b396bd/src/backend/postmaster/postmaster.c#L3573-L3575

But I don't know the full implications of that regarding systemd and running a true read-replica.
