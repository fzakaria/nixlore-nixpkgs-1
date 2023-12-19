From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: Support out-of-tree builds
Date: Tue, 19 Dec 2023 14:31:25 +0000
Message-ID: <273893.rc1431483026@nixpkgs.nixlore.dev>
In-Reply-To: <273893.rc1431157288@nixpkgs.nixlore.dev>
References: <273893@nixpkgs.nixlore.dev> <273893.rc1431157288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273893#discussion_r1431483026
X-GitHub-Login: infinisil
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

Yeah, for now I think your suggestion is good. This is such a rare case that I don't think it's worthwhile writing more about it for the time being.
