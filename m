From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 15:05:07 +0000
Message-ID: <352966.c2453017568@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453017568
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one thing that will still not be possible with that is to build all non-broken extensions for one (or all) postgresql version at once

I mean, it was the case already that you could only build extensions selectively or all, right?

> which might not always be in nixos/tests/postgresql, because they are defined in the package itself

So if we have a `default.nix` in `nixos/tests/postgresql.nix` that exposes all tests as attributes (also for each psotgresql version), then this is also exposed via `pkgs.nixosTests`. This means that we could just do `passthru.tests = { inherit (nixosTests.postgresql) postgresql_version postgresql_jit_version postgresql_wal_receiver_version ...; }`, right?
