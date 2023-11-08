From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Wed, 08 Nov 2023 01:19:08 +0000
Message-ID: <264891.c1800849247@nixpkgs.nixlore.dev>
In-Reply-To: <264891@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#issuecomment-1800849247
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk Pretty much every Git-based project using stable Nix can benefit from this function, since it provides a good base set of files to further customise. Even manually it's not practically possible to do this without this function, because you'd have to list each file tracked in Git individually in a `unions`, there's no nice way to get the list of git-tracked files.

Comparatively, this is already possible with `lib.sources`, because you can just do `lib.cleanSourceWith { src = builtins.fetchGit ./.; filter = ...; }` or so.

There is a possibility of having a `lib.git.lsTrackedFiles :: Path -> [ Path ]`, then one could do

```nix
# Equivalent to the proposed lib.fileset.gitTracked ./.
lib.fileset.unions (lib.git.lsTrackedFiles ./.)
```

But:
- It's less lazy and less efficient, since everything file has to go through the length-strict list
- It would be less discoverable and be more annoying to type

I'd prefer just having `lib.fileset.gitTracked` for convenience (whose importance we shouldn't underestimate).
