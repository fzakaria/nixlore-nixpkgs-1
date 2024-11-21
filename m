From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pgvecto-rs: 0.3.0 -> 0.4.0
Date: Thu, 21 Nov 2024 10:41:30 +0000
Message-ID: <357677.c2490761403@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677#issuecomment-2490761403
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther 

> Is this something that can / should be backported to 24.11? Or are there any breaking changes?

I think this is mostly used for Immich, so if Immich is not backported I wouldn't backport this either (it will break the Immich package otherwise). Also, we should probably wait for Immich support before merging this as well.

> The update to cargo-pgrx_0_12_5 breaks on darwin

That's unfortunate, but I don't have a darwin machine to test/debug. I'll just add `pkg-config` on Darwin as well, since that's in the README of `cargo-pgrx` since 0.12.0-alpha.1. https://github.com/pgcentralfoundation/pgrx/commit/61e373038d7aa9f9e71143a599a92a2175ded701

---

Also, would you prefer if I split the cargo-pgrx stuff into separate commits?
