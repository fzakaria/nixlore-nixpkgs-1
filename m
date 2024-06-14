From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Fri, 14 Jun 2024 14:47:53 +0000
Message-ID: <317258.c2168203274@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2168203274
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the `update-deps.sh` script for `skia-aseprite` be made to run together with the `gitUpdater`?

I suggest to use bash to execute the two routines, for fetching dependencies and updating package. It will work.

This works:
> nix-shell maintainers/scripts/update.nix --argstr package aseprite

This:
> nix-shell maintainers/scripts/update.nix --argstr package skia-aseprite

Errors as:
```
 ++ /nix/store/md9apn3290h7kv0x198ihaaa3k6icg4b-gnugrep-3.11/bin/grep '^[0-9]'
 + tags=
```

I don't know if this `nix-shell` will make sense for automation, there a confirmation dialog at `maintainers/scripts/update.py`, that stops the execution. I'm trying to figure out an alternative means of achieving this. A direct execution would be best.

- PR for skipping prompt: https://github.com/NixOS/nixpkgs/pull/319860
