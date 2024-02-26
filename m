From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Mon, 26 Feb 2024 19:38:36 +0000
Message-ID: <282886.c1965107276@nixpkgs.nixlore.dev>
In-Reply-To: <282886@nixpkgs.nixlore.dev>
References: <282886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886#issuecomment-1965107276
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks kinda ok, but it seems that we still need a test and/or assertion that checks file ownership.

Added a simple test.

> The real documentation is over at `doc/build-helpers/images/dockertools.section.md`.

Ah, updated.

> (I think we should remove these comments and refer to that file instead.)

Done.

> Which files are affected by this?

This change is only for the store. Everything else can be fixed up in `fakeRootCommands` cheaply.

(We can't just `chown -R` the `/nix/store` in `fakeRootCommands` because that unfortunately causes the final layer to contain a copy of the entire store, just with different ownership.)

> Does it interact with `fakeRootCommands`?

No, in fact you will probably need to use it to make use of this, as in the example in the issue description.
