From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 04:01:51 +0000
Message-ID: <272380.c2196092057@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2196092057
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've applied most of the remaining suggestions.

It can be hard to follow the previous reviews, so here are the links to the discussions that are still open:

important:

- [we should check that everything builds on all platforms, especially signald on darwin, which was previously unsupported](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428811860)
- ~~[what to do with builtins.storePath?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428614720)~~
- ~~[race condition in the update script on super high load machines?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428616510) I'd assume 0.5s is enough practically anywhere~~
- ~~should the lockfile name be forced to deps.json, so there can only be one gradle derivation per directory? [1](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428618934) [2](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428621357)~~

bikeshedding:

- ~~[is /opt or /share better?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428605894)~~
- ~~[is attrOverrides confusing because of its similarity with overrideAttrs? maybe this should be removed completely as it's not currently used and can always be added back without rebuilds](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1655596298)~~
- [should the docs be clearer on what "env vars" in the context of stdenv.mkDerivation are?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428608286)
- [it's fine that these are sha256 rather than sri hashes, right?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428610694)
- [do we remove code that handles the "no pname" case?](https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428613458)

if no progress is done on any of these questions, I think it's better to merge this as-is and iterate on this solution later - obviously, after making sure all the packages actually build

Some ideas for later that I don't want to make part of this PR:

- Ghidra uses pip and wheels now - shouldn't these wheels be patched to work on NixOS? The cache successfully intercepts them, so it can be patched if necessary.
- nix-update integration, `passthru.updateScript` (the best way to do it would probably be to introduce update script combinators)
