From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Fri, 28 Feb 2025 17:57:25 +0000
Message-ID: <380683.c2691241251@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2691241251
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize that setting `meta.badPlatforms` causes evaluation errors, so one can't do something like

```console
nix-build -A tests.stdenv.hooks.no-broken-symlinks
```

to run all the tests.

That shouldn't be a problem for Hydra due to the way it performs evaluation, but it is inconvenient if you're not using `nix-eval-jobs` to get the derivations to realize.

I don't know what's recommended with respect to attribute set consistency across platforms -- I've previously been told that packages should be present across platforms even if they are unsupported because missing attributes issue an `abort` instead of a `throw` (which can be caught).

That said, I'm happy with this as-is.

Anyone have any objections to merging?
