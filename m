From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.mame: fix incorrect hash
Date: Fri, 12 Apr 2024 23:07:28 +0000
Message-ID: <303494.c2052670995@nixpkgs.nixlore.dev>
In-Reply-To: <303494@nixpkgs.nixlore.dev>
References: <303494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303494#issuecomment-2052670995
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anyway to get the FOD that ofborg or the r-ryantm bot built? Without it, debugging seems quite difficult. The hash is the unpacked data, and the src is GitHub-generated for a specific commit, so it’s quite surprising (and worrisome) to see it change.

It does seem to be an issue specific for this repository. This is not the first time someone has reported to me that the hash for `libretro.mame` is wrong. But again, I don't think the issue is the bot itself, because at least 2 different places (r-ryantm and OfBorg) got the same hash.

Some possible causes:
- Maybe using the `GITHUB_TOKEN` (since both r-ryantm and OfBorg set it) for authenticated API access is causing the difference?
- Maybe it is something related to localization? Not sure if r-ryantm and OfBorg are hosted in a similar place (e.g.: AWS), but if they are this may be the cause?
- Maybe it is something related to the timing? E.g.: r-ryantm and OfBorg build close to each other (since once r-ryantm builds it will already open a PR that will trigger a OfBorg build), while users will take a while to build (the PR needs to be merged, go to master and then go to nixpkgs-unstable)

But anyway, this is definitely strange. Maybe I will switch this repo to use a Git clone instead of the GitHub tarball (e.g.: setting `leaveDotGit = true`).
