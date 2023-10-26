From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.fileset.toSource`: Improve error for unknown file types
Date: Thu, 26 Oct 2023 09:48:59 +0000
Message-ID: <263478.rc1372893690@nixpkgs.nixlore.dev>
In-Reply-To: <263478.patch.47c81d3286bd@nixpkgs.nixlore.dev>
References: <263478@nixpkgs.nixlore.dev> <263478.patch.47c81d3286bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263478#discussion_r1372893690
X-GitHub-Login: roberth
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

```suggestion
            lib.fileset.toSource: cannot add to the store: ${path}
```

- Make it an error message.
- At least remove the quoting from _fileset_. It is not a relevant identifier.
