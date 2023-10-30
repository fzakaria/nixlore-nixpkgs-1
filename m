From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.fileset.toSource`: Improve error for unknown file types
Date: Mon, 30 Oct 2023 11:46:44 +0000
Message-ID: <263478.rc1376072099@nixpkgs.nixlore.dev>
In-Reply-To: <263478.rc1372893690@nixpkgs.nixlore.dev>
References: <263478@nixpkgs.nixlore.dev> <263478.rc1372893690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263478#discussion_r1376072099
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -433,25 +433,37 @@ rec {
> [...]
> +        )
> +        # This is a way have an additional check in case the above is true without any significant performance cost
> +        && (
> +          # This relies on the fact that Nix only distinguishes path types "directory", "regular", "symlink" and "unknown",
> +          # so everything except "unknown" is allowed, sounds reasonably to rely on that
> +          type != "unknown"
> +          || throw ''
> +            lib.fileset.toSource: `fileset` contains the file ${path}

I'd like to leave the identifier in for consistency with the other error messages for `toSource`: https://github.com/NixOS/nixpkgs/blob/38e0d826c8896d0d6d14877e4b843f5812fd972d/lib/fileset/default.nix#L167-L183

I changed this to

> `fileset` contains a file that cannot be added to the store
