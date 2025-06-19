From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Thu, 19 Jun 2025 18:41:04 +0000
Message-ID: <392710.c2988881454@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2988881454
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased over master, which now has rustc 1.87, so this now builds and seems to work fine.

I just have one last concern: upstream now has a `make` crate which [handles the build process](https://github.com/tensorchord/VectorChord/blob/0.4.2/crates/make/src/main.rs). However, we're using `buildPgrxExtension`, which afaik is not compatible with this (upstream's code already sort of handles what `buildPgrxExtension` does I believe). Should we keep using `buildPgrxExtension`, or find a way to use upstream's script (which maybe doesn't support cross-compiling or other Nixpkgs "features")? cc @wolfgangwalther

> I remember that the vectorchord extension depends on another PostgreSQL extension. Did we figure out how to express that?

@dotlambda I unfortunately did not have time to look into that, so for now that's responsibility of whoever is using this extension ig
