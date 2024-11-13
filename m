From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Wed, 13 Nov 2024 14:14:35 +0000
Message-ID: <327064.c2473742517@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2473742517
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > zstd or other means of compression are not relevant to this discussion.
> 
> Well, if nix could decompress and cache files, say `builtins.fromJSON (builtins.decompress ./lock.json.zstd)`

We'd then have the issue that we'd be committing binary files instead of text files.

Git is at its best when working with text, especially when resolving merge conflicts.

Although perhaps some _specific_ lockfiles are already bad at avoiding merge collisions, so in those very specific edge cases we wouldn't be losing much by committing binary data...
