From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 09:52:33 +0000
Message-ID: <273893.rc1431169357@nixpkgs.nixlore.dev>
In-Reply-To: <273893.patch.4a70c1e4da8b@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev> <273893.patch.4a70c1e4da8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#discussion_r1431169357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -763,6 +763,14 @@ in {
> [...]
>      while the second argument is the path to the Git working tree.
> +
> +    Git repositories can also be fetched as a [Nix store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path)
> +    using a Git tree fetcher like `builtins.fetchGit` or `pkgs.fetchgit` (without `leaveDotGit`),
> +    for the purposes of so-called out-of-tree building.
> +    If such a fetched Git repository uses `gitTrackedWith` on a local path and is evaluated using `import`,
> +    the function returns the Git-tracked files even in such a case.
> +    So this function doesn't interfere with out-of-tree building.

This paragraph doesn't feel relatable to someone who's writing a source filter for their project, because they're not using `fetchGit`. I think what we're trying to explain here is that `gitTracked` tries to do the right thing if what's a repo for them is filtered away by someone else. `gitTracked` can only assume that this someone else fetched it the right way, and that's relevant, because `gitTracked` would seem involved in potential problems that are beyond its power.
(Sorry, no time for a suggestion rn)
