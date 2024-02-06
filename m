From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Tue, 06 Feb 2024 12:26:46 +0000
Message-ID: <280501.c1929421369@nixpkgs.nixlore.dev>
In-Reply-To: <280501@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#issuecomment-1929421369
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we default to using a shallow clone (`shallowClone ? true`), most of the time we start with an incomplete/missing list of all tags. The update script handles this by incrementally fetching more commits & associated tags:
```sh
depth=100
while (( $depth < 10000 )); do
  # <check & break if tag found>

  ${git}/bin/git fetch --depth="$depth" --tags
  depth=$(( $depth * 2 ))
done
```
The only 100% accurate ways of determining if the repo has *any* tags that I can see is if we either:
- don't use a shallow clone so we have all tags, at the cost of always requiring more time & space to fetch, or
- fetch everything once the 10000 incremental fetching range has been reached, going "we tried the quick way but it failed, now let's go the thorough route"

(Otherwise I'm not sure if the updater wouldn't just break / produce an incorrect bump if a repo had a 1.2.3 tag 10001 commits ago. I would assume it would happily submit `foobar: 1.2.3-unstable-2024-02-05 -> 0-unstable-2024-02-06`.)

I can add that, so we can avoid `hardcodeZeroVersion = true` for tag-less repos.
