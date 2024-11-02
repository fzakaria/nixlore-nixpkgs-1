From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql: improve passthru.tests
Date: Sat, 02 Nov 2024 15:22:44 +0000
Message-ID: <352966.c2453021991@nixpkgs.nixlore.dev>
In-Reply-To: <352966@nixpkgs.nixlore.dev>
References: <352966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352966#issuecomment-2453021991
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, it was the case already that you could only build extensions selectively or all, right?

Yes. But doing `nix-build -A postgresql.pkgs` is really annoying, because of broken packages.

> So if we have a `default.nix` in `nixos/tests/postgresql.nix` that exposes all tests as attributes (also for each psotgresql version), then this is also exposed via `pkgs.nixosTests`.

Hm, is it? Not sure about that. I would `nixosTests.postgresql` and `nixosTests.postgresql-wal-receiver` still to be "top-level nixosTests" attributes.. or are you thinking of `nixosTests.postgresql.default` and `nixosTests.postgresql.wal-receiver` etc. instead?

> This means that we could just do `passthru.tests = { inherit (nixosTests.postgresql) postgresql_version postgresql_jit_version postgresql_wal_receiver_version ...; }`, right?

Hm, yeah it seems like you want `nixosTests.postgresql` to contain all postgresql tests as attributes. OK.

But I think the versioned attributes would still be one level below that.

I don't understand the part where you want to add a `_version`ed test to `passthru.tests`. Do you want to run tests for **all** postgres versions when you build `postgresql.tests`?

Anyway, I think I have an idea for the `nixosTests/postgresql` related part. Let's see what I come up with. The one thing that is still missing in my model is the extensions thing - but we can come to that later.
