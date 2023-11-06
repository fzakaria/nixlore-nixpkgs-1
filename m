From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.gitTracked`: init
Date: Mon, 06 Nov 2023 23:02:38 +0000
Message-ID: <264891.rc1384153007@nixpkgs.nixlore.dev>
In-Reply-To: <264891.patch.d33f1a62f5bd@nixpkgs.nixlore.dev>
References: <264891@nixpkgs.nixlore.dev> <264891.patch.d33f1a62f5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264891#discussion_r1384153007
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -756,4 +756,27 @@ rec {
> [...]
> +
> +  # Mirrors the contents of a Nix store path relative to a local path as a file set.
> +  # Some notes:
> +  # - The store path is read at evaluation time.
> +  # - The store path must not include files that don't exist in the respective local path.
> +  #
> +  # Type: Path -> String -> FileSet
> +  _mirrorStorePath = localPath: storePath:

@roberth I'm not sure about that, because this function here (or something like it) would have to be exposed, since it creates the internal representation from the store path. And generally it doesn't seem possible to expose it in a safe way, it's really quiet internal. I'm also not sure if it even has any valid use case other than for `builtins.fetchGit`. We _could_ just ignore that and import the internal function, but I'd rather not violate library boundaries.

The alternative of just having `lib.fileset.gitTracked` for now seems _fine_ to me. The function won't be ambiguous here and it's clear what it does, I don't think it's a problem.
