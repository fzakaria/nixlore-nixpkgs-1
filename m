From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-{agent,cli,server}: 2.8.3 -> 3.0.1, invert deprecation wrapper for woodpecker-cli
Date: Sat, 25 Jan 2025 01:40:28 +0000
Message-ID: <375606.c2613711921@nixpkgs.nixlore.dev>
In-Reply-To: <375606@nixpkgs.nixlore.dev>
References: <375606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375606#issuecomment-2613711921
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unrelated to the cli name change, since nixkpgs has pnpm helpers now, should we (for a future PR) think about switching to them instead of using the pre-built deps fetched from the release assets? I've been playing around with it in some spare time, but am running into some issues with the upgrade script (mainly around ensuring the correct hashes are swapped into the correct places.

FWIW I did not use the provided update script for this.
I looked at it and all the derivations involved and decided to change those two strings, version and hash, by hand.
Especially given the way I iterated on this before committing and opening this PR /shrug.

I can share some thoughts on the pnpm thing as nixpkgs maintainer that isn't part of the woodpecker maintainers.
Note that you and the other `woodpecker-{agent,cli,server}.meta.maintainers` should and have the last word on this.

With that out of the way:

I think I heard the pnpm support in nixpkgs still has some issues, but nothing that should outright prevent you from using it.
Not relying on release artifacts is universally preferred in nixpkgs.
So if you feel like working on that, please do.

https://github.com/Mic92/nix-update supports updating pnpm FODs/hashes, even if not explicitly listed in the project's README.
See https://github.com/Mic92/nix-update/pull/255.

So I would suggest simply using nix-update for this and removing `update.sh`.
It should make this a lot easier and likely less fragile :)
