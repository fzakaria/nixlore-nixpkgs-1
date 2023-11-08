From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Wed, 08 Nov 2023 08:42:28 +0000
Message-ID: <266172.c1801332492@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1801332492
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried an approach that modified haskell-modules/generic-builder.nix, but that’s not really the right place, and it resulted in tons of rebuilds

I haven't been following these clang changes.  Could you be more specific about where would be the right place to make these fixes?

For instance, if you don't fix `haskell-modules/generic-builder.nix`, will there be lots of downstream breakages in end-user's Haskell projects?

> Once cc-wrapper is fixed so clang includes libc++abi automatically even when it’s invoked as just clang, these commits can be reverted.

Is there an issue/PR  you could link to in the code that made it easier to track when this happens?  (Maybe it is https://github.com/NixOS/nixpkgs/issues/166205?)

Also, if these commits are meant to just all be reverted soon, it might make it easier for us if all of the changes in this PR were included in a single commit.
