From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Fri, 10 Nov 2023 20:25:28 +0000
Message-ID: <264891.rc1389878580@nixpkgs.nixlore.dev>
In-Reply-To: <264891.rc1389833673@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev> <264891.rc1389833673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#discussion_r1389878580
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -510,4 +516,107 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +
> +      # Include only files tracked by the Git repository in the parent directory
> +      # that are also in the current directory
> +      intersection ./. (gitTracked ../.)
> +  */
> +  gitTracked =
> +    /*
> +      The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to a local working directory of the Git repository whose tracked files to include.

```suggestion
      The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to the working directory of a local Git repository.
      This directory must contain a `.git` file or subdirectory.
```

- Switch "the" and "a" around, so we don't suggest there's any choice of directories within a repo. (Technically it may have worktrees but that's not even of secondary importance, and can be fully explained by a small vagueness on our end when it comes to the definition of repository.)

If that's not ok, consider

```suggestion
      The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to a local non-bare Git repository.
      This directory must contain a `.git` file or subdirectory.
```

or if you don't mind an association with the worktree feature, we can be really brief:

```suggestion
      The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to a local Git worktree with a valid `.git` file or directory.
```
