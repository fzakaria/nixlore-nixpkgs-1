From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sat, 11 Jan 2025 10:48:44 +0000
Message-ID: <303849.c2585201086@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2585201086
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m-bdf thanks for your feedback, I applied the suggestion for the tests.

> pkgsMusl seems broken on NixOS:

This works now:

```
% nix-instantiate --eval --arg configuration {} ./nixos -A pkgs.pkgsMusl.stdenv.hostPlatform.libc
"musl"
```

> Imho, this is an existing bug in `lib.systems.elaborate`, that we're uncovering here.

Not much we can do about systems.elaborate, it's not designed to return "correct" systems with arbitrary overrides applied. `pkgs/top-level/default.nix` takes care to never pass on the elaborated system, but the original localSystem/crossSystem args for that purpose. I added a new commit to make the nixos-nixpkgs module work the same way - passing on the original arguments instead of a fully elaborated system.
