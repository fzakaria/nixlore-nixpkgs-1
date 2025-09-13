From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sat, 13 Sep 2025 15:04:28 +0000
Message-ID: <387337.c3288501562@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-3288501562
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We *could* have versioning in the future, but this PR currently does *not* break any hashes.

It only breaks an assumption about the final layout of stuff, not the FOD hash.

Currently, the place I could imagine versioning being needed is if we start supporting multiple non-git registries and also want to support duplicate packages in there (because we currently just have only one "tarballs" directory in the FOD, unlike with git deps)

Be we could still avoid versioning even in that situation by being sneaky and adding special cases.

---

In any case, having this double layered fetcher implementation is very ideal when considering hash stability.
(The cache concern is another story)

---

The annoying thing for this change specifically would be backporting.
Can we really backport this small breaking change, even if it doesn't break the hashes? I don't think we can. Out of tree stuff may also be relying on the layout assumptions.
And if we cant backport, the workaround patches in stable will still be needed for some packages that hacked around the no duplicate packages support.
