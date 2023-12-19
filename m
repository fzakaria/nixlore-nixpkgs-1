From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 09:42:30 +0000
Message-ID: <273893.rc1431157288@nixpkgs.nixlore.dev>
In-Reply-To: <273893.patch.4a70c1e4da8b@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev> <273893.patch.4a70c1e4da8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#discussion_r1431157288
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -861,28 +863,55 @@ rec {
> [...]
> +          # This function should throw in such a case, because
> +          # - `fetchGit` doesn't generally work with `.git` directories in store paths
> +          # - Importing the entire path could include Git-tracked files
> +          throw ''
> +            lib.fileset.${function}: The ${argument} (${toString path}) is a store path within a working tree of a Git repository.
> +                This indicates that a source directory was imported into the store using a method such as `import "''${./.}"` or `path:.`.
> +                This function currently does not support such a use case, since it currently relies on `builtins.fetchGit`.
> +                See https://github.com/NixOS/nix/issues/9292.''

Even then, it'd be inefficient to copy at least a whole `.git` into the store every time. Those can be quite big.

```suggestion
                You could make this work by using a fetcher such as `fetchGit` instead of copying the whole repository.
                If you can't avoid copying the repo to the store, see https://github.com/NixOS/nix/issues/9292.''
```

It would be great to link a more useful resource that explains what to do instead, because I don't think anyone should rely on that issue to be fixed, because copying a repo into the store is just not good for performance.

Perhaps sometimes even security, if it actually happened to be local and it has unencrypted un-added secrets, although that's a vaguely recognizable condition, that does not originate from `fileset`, and isn't fixable by `fileset`.
