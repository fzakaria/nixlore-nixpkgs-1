From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add applyPatches and support patch directories
Date: Mon, 19 Aug 2024 15:15:03 +0000
Message-ID: <335579.rc1721957446@nixpkgs.nixlore.dev>
In-Reply-To: <335579.patch.2bf6953f97d5@nixpkgs.nixlore.dev>
References: <335579@nixpkgs.nixlore.dev> <335579.patch.2bf6953f97d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335579#discussion_r1721957446
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -1136,6 +1136,29 @@ Example removing all references to the compiler in the output:
> [...]
> +a list of patch files to apply. The `series` file lists patch file paths, one
> +per line, relative to the patch set directory. Empty lines and comments (lines
> +starting with `#`) are ignored. It is an error if a line starts with either `-`
> +or `+`.
> +
> +When processing a directory without a `series` file, only files with standard
> +patch extensions `.patch` and `.diff` will be considered for application,
> +optionally with compressed file name extension (e.g. `.patch.gz`).

Will they be sorted or is there non-determinism based on inode order? 👀
