From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.fileset.toSource`: Improve error for unknown file types
Date: Mon, 30 Oct 2023 12:12:17 +0000
Message-ID: <263478.rc1376100142@nixpkgs.nixlore.dev>
In-Reply-To: <263478.rc1372893690@nixpkgs.nixlore.dev>
References: <263478@nixpkgs.nixlore.dev> <263478.rc1372893690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263478#discussion_r1376100142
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

> * It is not a relevant identifier.

I was wrong. It is an attribute name, which is very relevant. :facepalm:
