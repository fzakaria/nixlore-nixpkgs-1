From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 14:28:08 +0000
Message-ID: <273893.rc1431478663@nixpkgs.nixlore.dev>
In-Reply-To: <273893.rc1431169357@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev> <273893.rc1431169357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#discussion_r1431478663
X-GitHub-Login: infinisil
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

The last sentence feels a bit like fetchers need to implement support for this explicitly, how about just:

> Fetchers with such behavior include `builtins.fetchGit`, `builtins.fetchTree` (experimental), and `pkgs.fetchgit` when used without `leaveDotGit`.

Otherwise this sounds good to me
