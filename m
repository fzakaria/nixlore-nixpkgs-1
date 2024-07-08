From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: cleanup; move packages to `pkgs/by-name`; format via `nixfmt-rfc-style`
Date: Mon, 08 Jul 2024 12:08:02 +0000
Message-ID: <325128.c2213856854@nixpkgs.nixlore.dev>
In-Reply-To: <325128@nixpkgs.nixlore.dev>
References: <325128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325128#issuecomment-2213856854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think formatting files you touch is in the spirit of https://github.com/NixOS/nixpkgs/pull/322537, which will soon make it mandatory precisely to enable this kind of incremental transition; there’s clearly no question of ownership there and no real grounds to hold back on formatting any given leaf package that doesn’t have a ton of existing open PRs.

Moving into `pkgs/by-name` I can understand there being some maintainer discretion on; the story for doing that across the entire tree hasn’t been entirely worked out there, and CI ratchet checks means that there’s no easy way of undoing it in case some of the functionality that cannot be used with `pkgs/by-name` becomes required at a later date. Still, for simple leaf packages it also seems fine to me.

If a maintainer objects then of course their reasons should be taken into consideration, and I do think that those migrations should be in separate commits from any other changes to make reviewing the diffs easier. But, while I grant that there is some nuance here, I personally disagree with @dali99 about the extent to which there is any firm consensus or guideline against doing these clean‐ups, as long as you have another meaningful change to make to the packages anyway. The [documentation for `pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/fcf65eb2954fc78232b038ceef5d6a5390a734ec/pkgs/by-name/README.md#manual-migration-guidelines) states:

> Manual migrations should only be lightly encouraged if the relevant code is being worked on anyways. For example with a package update or refactoring.

…which, while hardly an urgent endorsement, certainly doesn’t advise *against* it.
