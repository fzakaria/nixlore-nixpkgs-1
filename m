From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pgvecto-rs: 0.3.0 -> 0.4.0
Date: Thu, 21 Nov 2024 10:50:53 +0000
Message-ID: <357677.c2490781534@nixpkgs.nixlore.dev>
In-Reply-To: <357677@nixpkgs.nixlore.dev>
References: <357677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357677#issuecomment-2490781534
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, would you prefer if I split the cargo-pgrx stuff into separate commits?

If you do, then like this:
- Add the new cargo-pgrx version, but don't remove the old, in the first commit. Do the fix with pkg-config etc as well.
- Update pgvector-rs to the new version, including changing the cargo-pgrx version it uses.
- Either drop the old cargo-pgrx version in the pgvecto-rs commit already or have it as a separate commit.

This ensures that everything is still consistent after the first commit, which would not be the case if you were to replace the alpha version with the newer version of cargo-pgrx entirely in the first commit.

> so if Immich is not backported I wouldn't backport this either (it will break the Immich package otherwise). Also, we should probably wait for Immich support before merging this as well.

I see. That means since we don't know whether a possibly new version of Immich will have breaking changes or not, we also can't tell right now whether to backport or not, yet.

> I think this is mostly used for Immich

I'm pretty sure people also use this extension standalone - at least I would expect every postgres extension in nixpkgs to be used that way, too. So there is value in updating this even without considering Immich.

Of course, we shouldn't break Immich either.
