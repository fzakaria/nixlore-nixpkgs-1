From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 14:21:41 +0000
Message-ID: <273893.rc1431469651@nixpkgs.nixlore.dev>
In-Reply-To: <273893.rc1431169357@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev> <273893.rc1431169357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#discussion_r1431469651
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

```suggestion
    `gitTrackedWith` does not perform any filtering when the path is a [Nix store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path) and not a repository.
    In this way, it accommodates the use case where the expression that makes the `gitTracked` call does not reside in an actual git repository anymore, and has presumably already been fetched in a way that excludes untracked files.
    Fetchers that are expected to implement such equivalent behavior include `builtins.fetchGit`, `builtins.fetchTree` (experimental), and `pkgs.fetchgit` when used without `leaveDotGit`.

```

-----

> so-called

Can do without the jargon.
