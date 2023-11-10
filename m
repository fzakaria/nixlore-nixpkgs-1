From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Fri, 10 Nov 2023 19:36:50 +0000
Message-ID: <264891.c1806330518@nixpkgs.nixlore.dev>
In-Reply-To: <264891@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#issuecomment-1806330518
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps also relevant is a helper that only applies this when there's a `.git` at the expected location. That way users can support local development and tarballs simultaneously, e.g. if the code will be used in another project via `niv` or flakes.

This could be done with

```nix
if builtins.pathExists ./.git then
  gitTracked ./.
else
  ./.
```

But yeah having a convenience function for this might be nice. Better in a separate PR though :)

> EDIT: actually it's not possible, because tracked and non-ignored are different sets, where tracked requires reading the staging area, which I don't think is feasible.

Hehe yeah, I wonder if we should have a combination of the two though, something like "all files that would be tracked if you ran git add -A". Probably that would be
```nix
let
  tracked = gitTracked ./.;
  ignored = gitIgnored ./.;
in
union tracked
  (intersection
    (difference ./. tracked)
    (difference ./. ignored)
  )
```

(and probably some nice set identity could be used to make this smaller).

But that's also for another PR :)
