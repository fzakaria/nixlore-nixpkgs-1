From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.fileset: support fileFilter for file sets
Date: Thu, 29 May 2025 01:08:46 +0000
Message-ID: <411409.c2917950855@nixpkgs.nixlore.dev>
In-Reply-To: <411409@nixpkgs.nixlore.dev>
References: <411409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411409#issuecomment-2917950855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting!

> To actually ping codeowners on a PR, those file matching rules need to be applied to the list of files that the PR touched. Since files can both be added and removed in a PR, some of those touched files will not actually exist in the nixpkgs checkout from which the rules are applied. Thus, I came up with the concept of "virtual files". Those don't really exist (or maybe they do, but we don't care), but can mostly be operated on the same way as regular files and directories.

This use case doesn't really align with what the fileset library was written for, which is to make importing of local paths into the store easier. I can see where the desire to use it for more comes from though, because the abstraction of sets of files is useful regardless.

I can see some problems with this, because notably at least the `difference` combinator requires the ability to list directory entries. E.g. this won't work:
```
difference (virtual ./.) (virtual ./foo.nix)
```

I'm worried that other parts of the library also won't work as people would expect.

---

Instead, if you want to use file sets for selecting files, how about an implementation like this:
- Using `lib.fileset.toList` to list files for owners in the nixpkgs checkout from which the rules are applied. This is also nice because it will error on files that are missing, automatically forcing people to update code owners on file moves/removals.
- Using `lib.path.removePrefix ./.` to turn the paths into subpaths relative to the Nixpkgs root, which can then be put into an attribute set keyed by the subpaths.
- Intersecting that with the paths that have changed.

Although I'm also having a hard time imagining how a fileset-based code owner specification that doesn't suffer from other problems would look like.
