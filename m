From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Fri, 10 Nov 2023 19:26:53 +0000
Message-ID: <264891.rc1389825232@nixpkgs.nixlore.dev>
In-Reply-To: <264891.rc1389786984@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev> <264891.rc1389786984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#discussion_r1389825232
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -510,4 +516,107 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
>        # but that would then duplicate work for consumers of the fileset, because then they have to coerce it again
>        actualFileset;
> +
> +  /*
> +    Like [`gitTrackedWith`](#function-library-lib.fileset.gitTrackedWith) with `{}` as the first argument, therefore using the defaults.
> +
> +    Type:
> +      gitTracked :: Path -> FileSet

It does have a sentence of docs if you look above the function argument:

> The [path](https://nixos.org/manual/nix/stable/language/values#type-path) to a local working directory of the Git repository whose tracked files to include.

I guess I could add a mention that a git working directory must have a `.git`.
